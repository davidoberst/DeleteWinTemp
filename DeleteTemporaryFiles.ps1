#Delete temporary files powershell

Set-Location $env:TEMP
Remove-Item * -Recurse -Force -ErrorAction SilentlyContinue -ErrorVariable cleanupErr
Start-Sleep -Seconds 1
Write-Host 'Temporary files deleted succcessfully' -ForegroundColor Green
if(Get-ChildItem -Path $env:TEMP -Force | Select-Object -First 1){ 
 Start-Sleep -Seconds 1
 Write-Warning 'There are still items that could not be deleted because they are being used by another process. Please restart your PC or try deleting them manually.'
}
