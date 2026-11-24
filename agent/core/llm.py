import __main__
import subprocess
import socket
import time


def start_ollama(host="localhost", port=11434):

    try:
        with socket.create_connection((host, port), timeout=1):
            print("✅ Ollama is running.")
            return
    except OSError:
        print("🚀 Starting Ollama...")

    subprocess.Popen(
        ["ollama", "serve"],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        start_new_session=True
    )

    for _ in range(15):
        try:
            with socket.create_connection((host, port), timeout=1):
                print("✅ Ollama started successfully.")
                return
        except OSError:
            time.sleep(1)

    raise RuntimeError("❌ Could not start Ollama.")

def stop_ollama():
    subprocess.run(["pkill", "ollama"], check=False)
    print("🛑 Ollama stopped.")

if __name__ == "__main__":
    start_ollama()
