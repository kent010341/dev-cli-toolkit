# Windows Setup

Add the `bin` directory to your `PATH` so the scripts are available system-wide.

## Option 1 — PowerShell (current user, persistent)

```powershell
$binPath = "<path-to-repo>\windows\bin"
[Environment]::SetEnvironmentVariable(
    "Path",
    [Environment]::GetEnvironmentVariable("Path", "User") + ";$binPath",
    "User"
)
```

Restart your terminal after running the command.

## Option 2 — GUI

1. Open **Start** → search for **"Edit the system environment variables"**
2. Click **Environment Variables…**
3. Under **User variables**, select **Path** and click **Edit…**
4. Click **New** and paste the full path to `windows\bin`
5. Click **OK** on all dialogs and restart your terminal
