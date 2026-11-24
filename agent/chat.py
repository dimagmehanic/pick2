from .core import start_ollama, stop_ollama

def chat(h='localhost', p=11434):
    start_ollama(host=h, port=p)
# stop_ollama()

import ollama
