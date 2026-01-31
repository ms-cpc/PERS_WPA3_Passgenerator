@echo off
setlocal enabledelayedexpansion

set "chars=ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()-_+="

set "passphrase="

for /l %%i in (1,1,14) do (
    set /a index=!random! %% 76
    for /f %%j in ("!index!") do set "passphrase=!passphrase!!chars:~%%j,1!"
)

echo Your random WPA3 passphrase is: %passphrase%

pause
@echo off
setlocal enabledelayedexpansion

set "chars=ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()-_+="

for /l %%k in (1,1,100) do (
    set "passphrase="
    for /l %%i in (1,1,15) do (
        set /a index=!random! %% 76
        for /f %%j in ("!index!") do set "passphrase=!passphrase!!chars:~%%j,1!"
    )
    echo !passphrase!
)
pause