@echo off
REM Launch Core Execution Agent
REM This script launches the core execution agent with the proper constraints

echo Starting Core Execution Agent...
echo ================================

REM Set environment variables for the execution context
set CONTEXT_TOKEN_LIMIT=60000
set MAX_CONCURRENT_OPERATIONS=1

REM Launch the core execution handler
python "%~dp0core-execution-handler.py" %*

echo.
echo Core Execution Agent session ended.