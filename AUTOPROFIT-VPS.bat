@echo off
cls

:: 
color 0A
title GERENCIADOR DE SESSAO - AUTOPROFIT

echo ===================================================
echo     GERENCIADOR DE SESSAO - AUTOPROFIT
echo ===================================================
echo.
echo   [+] Configurando ambiente seguro...
echo   [+] Sincronizando credenciais acesso...
echo   [+] Ajustando resolucao da tela...
echo.
echo   POR FAVOR, AGUARDE. A SESSAO ABRIRA EM INSTANTES...
echo ===================================================

set "SCRIPT_PATH=%TEMP%\conectar_final.ps1"

:: Escreve o script do PowerShell nativo
echo try { > "%SCRIPT_PATH%"
echo     Add-Type -AssemblyName System.Windows.Forms >> "%SCRIPT_PATH%"
echo     $Screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds >> "%SCRIPT_PATH%"
echo     $Width = $Screen.Width - 50 >> "%SCRIPT_PATH%"
echo     $Height = $Screen.Height - 90 >> "%SCRIPT_PATH%"
echo     $upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' >> "%SCRIPT_PATH%"
echo     $lower = 'abcdefghijklmnopqrstuvwxyz' >> "%SCRIPT_PATH%"
echo     $num   = '0123456789' >> "%SCRIPT_PATH%"
echo     $spec  = '!@#$^*' >> "%SCRIPT_PATH%"
echo     $Password = (-join (1..4 ^| %% { $upper[(Get-Random -Max $upper.Length)] })) + >> "%SCRIPT_PATH%"
echo                 (-join (1..4 ^| %% { $lower[(Get-Random -Max $lower.Length)] })) + >> "%SCRIPT_PATH%"
echo                 (-join (1..4 ^| %% { $num[(Get-Random -Max $num.Length)] })) + >> "%SCRIPT_PATH%"
echo                 (-join (1..4 ^| %% { $spec[(Get-Random -Max $spec.Length)] })) >> "%SCRIPT_PATH%"
echo     $User = [ADSI]"WinNT://$env:COMPUTERNAME/Operacional,user" >> "%SCRIPT_PATH%"
echo     $User.SetPassword($Password) >> "%SCRIPT_PATH%"
echo     cmdkey /generic:TERMSRV/localhost /user:Operacional /pass:$Password ^| Out-Null >> "%SCRIPT_PATH%"
echo     $RdpContent = "screen mode id:i:1`r`ndesktopwidth:i:$Width`r`ndesktopheight:i:$Height`r`nsmart sizing:i:1`r`ndisplayconnectionbar:i:0`r`nusername:s:Operacional" >> "%SCRIPT_PATH%"
echo     Set-Content -Path "$env:TEMP\AUTOPROFIT-VPS.rdp" -Value $RdpContent >> "%SCRIPT_PATH%"
echo     mstsc.exe "$env:TEMP\AUTOPROFIT-VPS.rdp" /v:localhost:3389 >> "%SCRIPT_PATH%"
echo } >> "%SCRIPT_PATH%"
echo catch { >> "%SCRIPT_PATH%"
echo     Write-Error $_ >> "%SCRIPT_PATH%"
echo } >> "%SCRIPT_PATH%"

:: Executa o PowerShell de forma visível (o CMD segura a tela até o RDP abrir)
powershell.exe -ExecutionPolicy Bypass -WindowStyle Normal -File "%SCRIPT_PATH%"

:: Limpa o arquivo gerado e encerra o processo do CMD após o RDP ser aberto
del "%SCRIPT_PATH%"
exit
