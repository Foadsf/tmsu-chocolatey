$ErrorActionPreference = 'Stop';
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64 = 'https://github.com/Foadsf/TMSU/releases/download/v0.8.0-test.2/tmsu-windows-installer.exe'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir
    fileType       = 'exe'
    url64bit       = $url64
    softwareName   = 'TMSU'
    checksum64     = '7AC890E01C8DB0CC42777EC1B3F2F6EA9705BD4AF0FC4BACEDE4F94CEC8FE15E'
    checksumType64 = 'sha256'
    silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
    validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
