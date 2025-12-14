#!/usr/bin/python3

import socket
import time
import threading
import queue
import os
import pathlib

os.chdir(pathlib.Path(__file__).parent)

from sys import argv

SOCKET_PATH = "/run/user/1000/stopwatch_socket"

# Shared state
paused = True
pause_time = time.time()
disabled = False
start = time.time()
cmd_queue = queue.Queue()

duration_mins = 45

def client_handler(conn):
    """Receive commands from a client and push them into the queue."""
    with conn:
        while True:
            data = conn.recv(1024)
            if not data:
                break
            cmd = data.decode().strip()
            cmd_queue.put(cmd)

def socket_server():
    """Accept connections and spawn handler threads."""
    sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    sock.bind(SOCKET_PATH)
    sock.listen(5)
    while True:
        conn, _ = sock.accept()
        threading.Thread(target=client_handler, args=(conn,), daemon=True).start()

def main_loop():
    """Main stopwatch loop that updates time and processes commands."""
    global paused, start, pause_time, disabled, duration_mins

    while True:
        # Process all queued commands
        try:
            while True:
                cmd = cmd_queue.get_nowait()

                if disabled:
                    if cmd == "reset":
                        disabled = False
                        start = time.time()
                        paused = True
                        pause_time = time.time()
                    else:
                        continue

                if cmd == "up":
                    duration_mins += 5
                elif cmd == "down":
                    if duration_mins != 5:
                        duration_mins -= 5

                if cmd == "pause":
                    if not paused:
                        # Pausing: record the time we paused at
                        paused = True
                        pause_time = time.time()
                    else:
                        # Resuming: shift start so elapsed stays consistent
                        paused = False
                        start += time.time() - pause_time
                        pause_time = 0
                elif cmd == "reset":
                    if paused:
                        pause_time = time.time()
                    start = time.time()
        except queue.Empty:
            pass

        # Compute elapsed depending on state
        if paused:
            elapsed = int(pause_time - start)
        else:
            elapsed = int(time.time() - start)

        left = int(duration_mins * 60) - elapsed

        hrs = left // 60**2
        mins = left // 60
        secs = left % 60

        if left == 0:
            if not disabled:
                disabled = True

        with open(pathlib.Path(__file__).parent / 'stp.txt', 'w') as f:
            if disabled:
                f.write(" 00:00:00")
            else:
                f.write(f" {hrs:02}:{mins:02}:{secs:02}")

        time.sleep(1)

if __name__ == "__main__" and "send" not in argv:
    # Remove old socket file if it exists
    if os.path.exists(SOCKET_PATH):
        os.remove(SOCKET_PATH)
    threading.Thread(target=socket_server, daemon=True).start()
    main_loop()
else:
    if not os.path.exists(SOCKET_PATH):
        print("Error: server socket does not exist. Is the server running?")
        exit(1)
    sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    sock.connect(SOCKET_PATH)
    sock.sendall(argv[2].encode() + b"\n")
    sock.close()

