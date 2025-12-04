Write-Host "Script started..."

# 强制使用多个 TLS 协议版本（TLS 1.0, 1.1, 1.2）
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12 -bor [System.Net.SecurityProtocolType]::Tls11 -bor [System.Net.SecurityProtocolType]::Tls

Write-Host "Checking if 7-Zip is installed..."

# 检查 7-Zip 是否已经安装
$7zipPath = "C:\Program Files\7-Zip\7z.exe"
if (Test-Path $7zipPath) {
    Write-Host "7-Zip is already installed."
} else {
    Write-Host "7-Zip is not installed. Proceeding with download..."

    # 获取操作系统类型
    $OS = [System.Environment]::OSVersion.Platform

    # 只在 Windows 系统上下载 7-Zip
    if ($OS -eq 'Win32NT') {
        $baseurl = 'https://www.7-zip.org/'
        Write-Host "Fetching 7-Zip download page..."
        $downloadlist = Invoke-WebRequest -Uri "$baseurl\download.html" -UseBasicParsing

        Write-Host "Page fetched successfully."

        # 查找 Windows 系统的下载链接（.exe 或 .msi 文件）
        $winDownload = $downloadlist.Links | Where-Object { $_.href -match '7z.*\.exe|.*\.msi' } | Select-Object -First 1

        if ($winDownload) {
            $downloadUrl = $baseurl + $winDownload.href
            Write-Host "Found download link: $downloadUrl"
            
            # 设置下载路径
            $downloadFile = "$env:USERPROFILE\Downloads\7zip_installer.exe"
            Write-Host "Downloading 7-Zip..."
            Invoke-WebRequest -Uri $downloadUrl -OutFile $downloadFile

            Write-Host "Download complete. Installing 7-Zip..."

            # 使用 .exe 安装文件进行安装（静默安装，且不显示窗口）
            Start-Process -FilePath $downloadFile -ArgumentList '/S' -Wait -NoNewWindow -WindowStyle Hidden

            Write-Host "7-Zip installation finished."
        } else {
            Write-Host "No Windows download link found."
        }
    } else {
        Write-Host "Non-Windows system detected. Skipping 7-Zip download."
    }
}

Write-Host "Script finished."


==========================================================================vbs
Set objShell = CreateObject("WScript.Shell")
objShell.Run "powershell.exe -ExecutionPolicy Bypass -File ""C:\Users\admin2\Desktop\1.ps1""", 0, False

=====================powershell
powershell.exe -ExecutionPolicy Bypass -File "C:\Users\admin2\Desktop\1.ps1"
