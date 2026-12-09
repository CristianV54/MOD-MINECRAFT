#!/usr/bin/env python3
"""Mouse e teclado falsos na tela virtual (Xvfb). Use pelo testes/cliente.sh mouse ...

Ações, em sequência:  move X Y | click | direito | tecla NOME | esperar SEGUNDOS
Ex.: mouse move 800 450 click esperar 1 tecla Escape
NOME é um nome de tecla do X (a, e, t, Escape, Return, F2, space, shift_L...).
Atenção: com o mouse "preso" no jogo (sem menu aberto), mover o mouse gira a câmera.
O clique direito em NPC e em bicho nem sempre pega: para testar o efeito de um botão,
prefira rodar no console o mesmo comando que o botão roda.
"""
import os
import sys
import time

from Xlib import X, XK, display
from Xlib.ext import xtest

d = display.Display(os.environ.get("DISPLAY", ":99"))


def botao(n):
    xtest.fake_input(d, X.ButtonPress, n); d.sync(); time.sleep(0.12)
    xtest.fake_input(d, X.ButtonRelease, n); d.sync()


a, i = sys.argv[1:], 0
while i < len(a):
    if a[i] == "move":
        xtest.fake_input(d, X.MotionNotify, x=int(a[i + 1]), y=int(a[i + 2])); d.sync(); i += 3
    elif a[i] == "click":
        botao(1); i += 1
    elif a[i] == "direito":
        botao(3); i += 1
    elif a[i] == "tecla":
        k = d.keysym_to_keycode(XK.string_to_keysym(a[i + 1]))
        xtest.fake_input(d, X.KeyPress, k); d.sync(); time.sleep(0.1)
        xtest.fake_input(d, X.KeyRelease, k); d.sync(); i += 2
    elif a[i] == "esperar":
        time.sleep(float(a[i + 1])); i += 2
    else:
        sys.exit(f"ação desconhecida: {a[i]}")
