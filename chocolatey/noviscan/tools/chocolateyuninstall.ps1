$ErrorActionPreference = 'Stop'

[array]$key = Get-UninstallRegistryKey -SoftwareName 'Noviscan*'

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $packageArgs = @{
      packageName    = $env:ChocolateyPackageName
      fileType       = 'exe'
      silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
      validExitCodes = @(0)
      file           = "$($_.UninstallString.Trim('"'))"
    }
    Uninstall-ChocolateyPackage @packageArgs
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found, nothing uninstalled."
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
