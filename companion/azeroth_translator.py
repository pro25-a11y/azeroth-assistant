#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Azeroth Translator Compagnon — v2 (pour WoW Forever)

Ce programme tourne SUR TON PC, à côté du jeu. Il :
  1. lit le fichier de log du chat que WoW écrit déjà sur ton disque,
  2. traduit en FRANÇAIS les messages anglais via le service MyMemory,
  3. affiche tout dans une petite fenêtre,
  4. te permet de taper un message en français, le traduit en anglais
     et le copie dans le presse-papiers pour que tu le colles dans le jeu.

Sécurité :
  - aucune donnée de connexion, aucun mot de passe, rien d'autre que le
    texte des messages est lu ;
  - le seul trafic réseau est la requête de traduction HTTPS vers
    api.mymemory.translated.net ;
  - aucune installation cachée, aucune modification du jeu.
"""

import glob
import json
import os
import queue
import re
import threading
import time
import tkinter as tk
import urllib.parse
import urllib.request
from tkinter import scrolledtext, ttk

API_URL = "https://api.mymemory.translated.net/get?q={q}&langpair={src}|{dst}"
DEFAULT_GAME_PATH = r"C:\Program Files (x86)\World of Warcraft"

_cache = {}


def api_translate(text, src, dst):
    """Traduit via MyMemory (service gratuit, sans inscription)."""
    key = (text, src, dst)
    if key in _cache:
        return _cache[key]
    url = API_URL.format(q=urllib.parse.quote(text), src=src, dst=dst)
    req = urllib.request.Request(url, headers={"User-Agent": "AzerothTranslator/2.0"})
    with urllib.request.urlopen(req, timeout=15) as resp:
        data = json.loads(resp.read().decode("utf-8"))
    out = (data.get("responseData") or {}).get("translatedText")
    if not out:
        raise RuntimeError("Réponse vide du service de traduction")
    out = re.sub(r"MYMEMORY WARNING:.*", "", out).strip()
    if not out:
        raise RuntimeError("Quota de traduction atteint, réessaie plus tard")
    _cache[key] = out
    return out


LINE_RE = re.compile(r"^\s*\[?[\d:]{3,8}\]?\s*(.*)$")
SPEAKER_RE = re.compile(r"\[([^\]]+)\]\s*$")


def parse_line(line):
    """Extrait (auteur, message) d'une ligne de ChatLog.txt, sinon (None, None)."""
    m = LINE_RE.match(line)
    if not m:
        return None, None
    rest = m.group(1)
    idx = rest.rfind(": ")
    if idx == -1:
        return None, None
    meta, msg = rest[:idx].strip(), rest[idx + 2:].strip()
    if not msg:
        return None, None
    speaker = SPEAKER_RE.search(meta)
    return (speaker.group(1) if speaker else meta), msg


class App:
    def __init__(self, root):
        self.root = root
        root.title("Azeroth Translator Compagnon — WoW Forever")
        root.geometry("640x520")

        self.q = queue.Queue()
        self.running = False
        self.log_path = None

        top = ttk.Frame(root, padding=8)
        top.pack(fill="x")

        ttk.Label(top, text="Dossier du jeu (World of Warcraft) :").grid(row=0, column=0, sticky="w")
        self.path_var = tk.StringVar(value=DEFAULT_GAME_PATH)
        ttk.Entry(top, textvariable=self.path_var, width=52).grid(row=0, column=1, sticky="we", padx=6)
        top.columnconfigure(1, weight=1)

        ttk.Label(top, text="Ton pseudo (ignoré dans les traductions) :").grid(row=1, column=0, sticky="w", pady=(4, 0))
        self.name_var = tk.StringVar()
        ttk.Entry(top, textvariable=self.name_var, width=24).grid(row=1, column=1, sticky="w", padx=6, pady=(4, 0))

        self.status = ttk.Label(root, text="Arrêté — active le log du chat dans le jeu : /console chatLogging 1",
                                foreground="#b00", padding=(8, 2))
        self.status.pack(fill="x")

        buttons = ttk.Frame(root, padding=(8, 0))
        buttons.pack(fill="x")
        self.toggle_btn = ttk.Button(buttons, text="▶ Démarrer la traduction", command=self.toggle)
        self.toggle_btn.pack(side="left")
        ttk.Button(buttons, text="🧹 Effacer", command=self.clear).pack(side="left", padx=6)

        self.output = scrolledtext.ScrolledText(root, height=16, wrap="word", state="disabled",
                                                font=("Segoe UI", 10))
        self.output.pack(fill="both", expand=True, padx=8, pady=6)

        out_box = ttk.LabelFrame(root, text="Écrire en français → anglais (copier-coller dans le chat du jeu)", padding=8)
        out_box.pack(fill="x", padx=8, pady=(0, 8))
        self.entry = ttk.Entry(out_box)
        self.entry.pack(fill="x")
        self.entry.bind("<Return>", lambda e: self.translate_out())
        row = ttk.Frame(out_box)
        row.pack(fill="x", pady=4)
        ttk.Button(row, text="🌍 Traduire", command=self.translate_out).pack(side="left")
        ttk.Button(row, text="📋 Copier la traduction", command=self.copy_out).pack(side="left", padx=6)
        self.out_result = tk.StringVar()
        ttk.Label(out_box, textvariable=self.out_result, foreground="#06c").pack(anchor="w")

        self.root.after(200, self.pump_queue)

    def log(self, text, tag=None):
        self.output.configure(state="normal")
        if tag:
            self.output.insert("end", text, tag)
        else:
            self.output.insert("end", text)
        self.output.see("end")
        self.output.configure(state="disabled")

    def clear(self):
        self.output.configure(state="normal")
        self.output.delete("1.0", "end")
        self.output.configure(state="disabled")

    def toggle(self):
        if self.running:
            self.running = False
            self.toggle_btn.configure(text="▶ Démarrer la traduction")
            self.status.configure(text="Arrêté", foreground="#b00")
            return
        self.log_path = self.find_log()
        if not self.log_path:
            self.status.configure(
                text="ChatLog.txt introuvable — dans le jeu tape : /console chatLogging 1 (puis envoie un message)",
                foreground="#b00")
            return
        self.running = True
        self.toggle_btn.configure(text="⏹ Arrêter")
        self.status.configure(text=f"Traduction active — log : {self.log_path}", foreground="#070")
        self.output.tag_configure("meta", foreground="#888")
        self.output.tag_configure("tr", foreground="#06c")
        threading.Thread(target=self.tail_loop, daemon=True).start()

    def find_log(self):
        base = self.path_var.get().strip()
        if not base:
            return None
        candidates = [
            os.path.join(base, "_forever_", "WTF", "Logs", "ChatLog.txt"),
            os.path.join(base, "_forever_", "Logs", "ChatLog.txt"),
            os.path.join(base, "WTF", "Logs", "ChatLog.txt"),
            os.path.join(base, "Logs", "ChatLog.txt"),
        ]
        candidates += sorted(glob.glob(os.path.join(base, "_*_", "WTF", "Logs", "ChatLog.txt")), reverse=True)
        candidates += sorted(glob.glob(os.path.join(base, "_*_", "Logs", "ChatLog.txt")), reverse=True)
        for c in candidates:
            if os.path.isfile(c):
                return c
        return None

    def tail_loop(self):
        path = self.log_path
        try:
            with open(path, "r", encoding="utf-8", errors="replace") as f:
                f.seek(0, os.SEEK_END)
                while self.running:
                    line = f.readline()
                    if not line:
                        if os.path.getsize(path) < f.tell():
                            f.seek(0)
                        time.sleep(0.5)
                        continue
                    author, msg = parse_line(line)
                    if not msg:
                        continue
                    own = self.name_var.get().strip()
                    if own and author and author.lower().startswith(own.lower()):
                        continue
                    self.q.put((author or "?", msg))
        except Exception as exc:
            self.q.put(("⚠ ERREUR", str(exc)))
            self.running = False

    def pump_queue(self):
        try:
            while True:
                author, msg = self.q.get_nowait()
                try:
                    fr = api_translate(msg, "en", "fr")
                    self.log(f"{author} : {msg}\n", "meta")
                    self.log(f"🇫🇷 → {fr}\n\n", "tr")
                except Exception as exc:
                    self.log(f"{author} : {msg}\n", "meta")
                    self.log(f"⚠ traduction indisponible ({exc})\n\n", "tr")
        except queue.Empty:
            pass
        self.root.after(300, self.pump_queue)

    def translate_out(self):
        text = self.entry.get().strip()
        if not text:
            return
        try:
            en = api_translate(text, "fr", "en")
            self.out_result.set(en)
            self.last_translation = en
        except Exception as exc:
            self.out_result.set(f"⚠ traduction indisponible ({exc})")

    def copy_out(self):
        text = getattr(self, "last_translation", "")
        if text:
            self.root.clipboard_clear()
            self.root.clipboard_append(text)
            self.out_result.set(text + "   (copié — colle-le dans le chat du jeu)")


def main():
    root = tk.Tk()
    App(root)
    root.mainloop()


if __name__ == "__main__":
    main()
