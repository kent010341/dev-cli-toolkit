@echo off
REM prune-branch: A script to clean up local Git branches that have been removed remotely.
REM
REM Usage:
REM   prune-branch
REM
REM This script is designed to be run within a Git repository. It first checks if the current
REM directory is a Git repository. If not, it outputs an error message and exits.
REM
REM The script performs a 'git fetch' with the --prune option to update and clean up remote-tracking 
REM branches. Then it identifies and deletes any local branches whose tracking branches are marked as 
REM 'gone' in the remote repository.
REM
REM This is useful for keeping the local Git repository clean and synchronized with the remote repository,
REM especially after branches have been merged and deleted remotely.
REM
REM Note: The script forcefully deletes the local branches without additional confirmation. Users should 
REM ensure they have no unmerged work on these branches before running the script.

REM Check if current directory is a Git repository
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo Current directory is not a Git repository!
    exit /b 1
)

echo Starting git fetch...
git fetch --prune
if errorlevel 1 (
    echo git fetch failed!
    exit /b 1
)
echo git fetch completed.

echo Cleaning up local branches removed from remote...
for /f "tokens=1" %%i in ('git branch -vv ^| findstr ": gone]"') do (
    if not "%%i"=="*" (
        git branch -D %%i
    )
)
echo Cleanup completed.
