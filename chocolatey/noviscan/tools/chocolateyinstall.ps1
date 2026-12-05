$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/Secufor/noviscan/releases/download/desktop-1.0.4-20261126145716.99f2098/NoviscanSetup-1.0.4%2B20261126145716.99f2098.exe'
  checksum64     = 'EB2F7BC3C67848B324C601320658620F3CFA7542DE6E284ACA8FC8E237498810'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
  softwareName   = 'Noviscan*'
}

Install-ChocolateyPackage @packageArgs
