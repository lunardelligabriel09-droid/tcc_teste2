# =========================================================
# MesaFácil - encerra o servidor MySQL local iniciado por start-mysql.ps1
# =========================================================

$mysqladmin = "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqladmin.exe"
$senha = Read-Host -Prompt "Senha do root do MySQL" -AsSecureString
$senhaTexto = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($senha))

& $mysqladmin -u root "-p$senhaTexto" shutdown
Write-Output "Comando de desligamento enviado ao MySQL."
