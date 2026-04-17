Create a virtual environment and make it a default environment:

- python -m venv ~/.local
- (windows only) mv ~/.local/Scripts ~/.local/bin
- Add ~/.local/bin to the PATH
    - (Windows) `[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";" + "$HOME\\.local\\bin", "User")`
    - Restart any open shells so the updated PATH is loaded.
- Confirm installation:
    - `python -c "import sys; assert '.local' in sys.executable"`
