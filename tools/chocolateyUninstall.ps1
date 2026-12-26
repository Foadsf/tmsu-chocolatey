$ErrorActionPreference = 'Stop'

$packageName = $env:ChocolateyPackageName
$softwareName = 'TMSU*'

[array]$key = Get-UninstallRegistryKey -SoftwareName $softwareName

if ($key.Count -eq 1) {
    $key | ForEach-Object {
        $file = $_.UninstallString -replace '"', ''
        $packageArgs = @{
            packageName    = $packageName
            fileType       = 'exe'
            silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
            validExitCodes = @(0, 3010, 1641)
            file           = $file
        }
        Uninstall-ChocolateyPackage @packageArgs
    }
}
elseif ($key.Count -eq 0) {
    Write-Warning "$packageName has already been uninstalled by other means."
}
else {
    Write-Warning "$($key.Count) matches found for '$softwareName'. Skipping automatic uninstall to avoid removing the wrong program."
}
