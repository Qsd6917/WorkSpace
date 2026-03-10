import os
import time
import threading
import subprocess
from watchdog.observers import Observer
from watchdog.events import FileSystemEventHandler
import websocket
import json
import http.server
import socketserver
from pathlib import Path

# Install required packages if not available
try:
    import websocket
except ImportError:
    print("Installing websocket-client...")
    subprocess.run(["pip", "install", "websocket-client"])
    import websocket

try:
    from watchdog.observers import Observer
    from watchdog.events import FileSystemEventHandler
except ImportError:
    print("Installing watchdog...")
    subprocess.run(["pip", "install", "watchdog"])
    from watchdog.observers import Observer
    from watchdog.events import FileSystemEventHandler

class GitCommitHandler(FileSystemEventHandler):
    def __init__(self, ws_connection):
        self.ws_connection = ws_connection
        self.last_commit_hash = self.get_current_commit()

    def get_current_commit(self):
        """Get the current git commit hash"""
        try:
            result = subprocess.run(['git', 'rev-parse', 'HEAD'],
                                  cwd=os.getcwd(),
                                  capture_output=True,
                                  text=True)
            return result.stdout.strip() if result.returncode == 0 else None
        except:
            return None

    def on_modified(self, event):
        if not event.is_directory and '.git' in event.src_path:
            current_commit = self.get_current_commit()

            # Check if there's a new commit by comparing hashes
            if current_commit and current_commit != self.last_commit_hash:
                print(f"New commit detected: {current_commit[:8]}")
                self.last_commit_hash = current_commit

                # Notify frontend via WebSocket
                try:
                    if self.ws_connection:
                        self.ws_connection.send("commit")
                        print("Notification sent to frontend!")
                except Exception as e:
                    print(f"Failed to send notification: {e}")

def start_websocket_server():
    """Start a simple WebSocket server to notify the frontend"""
    def on_message(ws, message):
        print(f"Received: {message}")

    def on_error(ws, error):
        print(f"WebSocket error: {error}")

    def on_close(ws, close_status_code, close_msg):
        print("WebSocket connection closed")

    def on_open(ws):
        print("WebSocket connection established")

    # Start WebSocket server
    websocket.enableTrace(False)
    server = websocket.WebSocketApp("ws://localhost:8080/",
                                   on_open=on_open,
                                   on_message=on_message,
                                   on_error=on_error,
                                   on_close=on_close)

    # Run the server in a separate thread
    server_thread = threading.Thread(target=lambda: server.run_forever())
    server_thread.daemon = True
    server_thread.start()

    return server

def monitor_git_commits():
    """Monitor the .git directory for changes"""
    git_path = os.path.join(os.getcwd(), '.git')

    if not os.path.exists(git_path):
        print(f"No git repository found at {git_path}. Looking for parent directories...")

        # Look for git repo in parent directories
        current_dir = Path(os.getcwd())
        for parent in current_dir.parents:
            git_repo_path = parent / '.git'
            if git_repo_path.exists():
                git_path = str(git_repo_path.parent)
                print(f"Found git repository at {git_path}")
                break
        else:
            print("No git repository found. Please run this script from a git repository.")
            return

    # Get the directory containing .git folder
    watch_path = os.path.dirname(git_path) if git_path.endswith('.git') else git_path

    # Create WebSocket server
    ws_server = start_websocket_server()

    # Create event handler
    event_handler = GitCommitHandler(ws_server)

    # Create observer
    observer = Observer()
    observer.schedule(event_handler, watch_path, recursive=True)

    # Start monitoring
    observer.start()
    print(f"Monitoring git commits at {watch_path}...")

    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        observer.stop()
        print("\nStopping git monitor...")

    observer.join()

if __name__ == "__main__":
    print("Starting OpenClaw's Git Commit Monitor...")
    print("This script will detect when you make git commits and trigger celebrations in your vibe space!")
    print("Press Ctrl+C to stop monitoring.")

    monitor_git_commits()