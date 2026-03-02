@echo off
setlocal enabledelayedexpansion

REM gfmp (Git Fetch, Master Checkout, Pull): A script to update the master branch of a Git repository.
REM
REM Usage:
REM   gfmp
REM
REM This script automates the process of updating the master branch in a Git repository. 
REM It first checks if the current directory is a Git repository and exits with an error if it's not.
REM
REM Steps performed by the script:
REM 1. Check if the current branch is already 'master'. If not, checkout to the 'master' branch.
REM 2. Run the 'prune-local-branch' script to clean up any local branches removed from the remote.
REM 3. Perform a 'git pull' to update the local master branch with changes from the remote repository.
REM
REM The script provides feedback at each step and will terminate with an error message if any step fails.
REM
REM Note: This script depends on the 'prune-local-branch' script being available in the path. 
REM Ensure 'prune-local-branch' is accessible before running 'gfmp'.

REM assert git repo
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo Current directory is not a Git repository!
    exit /b 1
)

REM Get the default branch name
for /f "delims=" %%i in ('git rev-parse --abbrev-ref origin/HEAD 2^>nul') do set "default_branch=%%i"
set "master_branch=!default_branch:origin/=!"

REM Get current branch
for /f "delims=" %%i in ('git symbolic-ref --short HEAD 2^>nul') do set "current_branch=%%i"

if "!current_branch!"=="!master_branch!" (
    echo Current branch is already !master_branch!.
) else (
    echo Checking out to !master_branch!...
    git checkout !master_branch!
    if errorlevel 1 (
        echo Failed to checkout to !master_branch!!
        exit /b 1
    )
    echo Successfully checked out to !master_branch!.
)

REM prune local branches removed from remote
echo Starting git fetch...
git fetch --prune
if errorlevel 1 (
    echo git fetch failed!
    exit /b 1
)
echo git fetch completed.

echo Starting to clean up local branches removed from remote...
for /f "tokens=1" %%i in ('git branch -vv ^| findstr ": gone]"') do (
    if not "%%i"=="*" (
        git branch -D %%i
    )
)
echo Cleanup completed.

REM perform git pull
echo Starting git pull to sync remote !master_branch!...
git pull
if errorlevel 1 (
    echo git pull failed!
    exit /b 1
)
echo git pull completed.
