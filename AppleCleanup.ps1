$ErrorActionPreference = 'Continue'
$systemDrive = $env:SystemDrive.TrimEnd('\')

Write-Host ''
Write-Host 'Appleゴミ掃除'
Write-Host '対象: ._ で始まるファイル、および .DS_Store'
Write-Host 'システムドライブは対象外です。'
Write-Host ''

$drives = @(
    Get-CimInstance Win32_LogicalDisk |
    Where-Object {
        $_.DeviceID -ne $systemDrive -and
        ($_.DriveType -eq 2 -or $_.DriveType -eq 3)
    } |
    Sort-Object DeviceID
)

if ($drives.Count -eq 0) {
    Write-Host '対象ドライブが見つかりません。'
    Read-Host 'Enterキーで終了'
    exit
}

for ($i = 0; $i -lt $drives.Count; $i++) {
    $label = $drives[$i].VolumeName
    if ([string]::IsNullOrWhiteSpace($label)) { $label = '(名前なし)' }
    Write-Host ("{0}: {1}  {2}" -f ($i + 1), $drives[$i].DeviceID, $label)
}

$choice = Read-Host '掃除するドライブ番号'
$number = 0
if (-not [int]::TryParse($choice, [ref]$number) -or $number -lt 1 -or $number -gt $drives.Count) {
    Write-Host '番号が正しくありません。'
    Read-Host 'Enterキーで終了'
    exit
}

$root = $drives[$number - 1].DeviceID + '\'
Write-Host ("検索中: {0}" -f $root)
$scanErrors = @()
$targets = @(
    Get-ChildItem -LiteralPath $root -Force -Recurse -File -ErrorAction SilentlyContinue -ErrorVariable +scanErrors |
    Where-Object {
        $_.Name.StartsWith('._', [System.StringComparison]::Ordinal) -or
        $_.Name -ceq '.DS_Store'
    }
)

Write-Host ("見つかったファイル数: {0}" -f $targets.Count)
foreach ($item in $targets) { Write-Host $item.FullName }

if ($targets.Count -eq 0) {
    Write-Host '削除対象はありません。'
    Read-Host 'Enterキーで終了'
    exit
}

$answer = Read-Host '上記のファイルを削除しますか？ (Y/N)'
if ($answer -notmatch '^(Y|y)$') {
    Write-Host '削除を中止しました。'
    Read-Host 'Enterキーで終了'
    exit
}

$deleted = 0
$failed = 0
foreach ($item in $targets) {
    try {
        Remove-Item -LiteralPath $item.FullName -Force -ErrorAction Stop
        $deleted++
    } catch {
        $failed++
        Write-Host ("削除できません: {0}" -f $item.FullName)
        Write-Host $_.Exception.Message
    }
}

Write-Host ("削除成功: {0} / 削除失敗: {1}" -f $deleted, $failed)
$verifyErrors = @()
$remaining = @(
    Get-ChildItem -LiteralPath $root -Force -Recurse -File -ErrorAction SilentlyContinue -ErrorVariable +verifyErrors |
    Where-Object {
        $_.Name.StartsWith('._', [System.StringComparison]::Ordinal) -or
        $_.Name -ceq '.DS_Store'
    }
)
Write-Host ("残っている対象ファイル: {0}" -f $remaining.Count)
if ($remaining.Count -gt 0) {
    foreach ($item in $remaining) { Write-Host $item.FullName }
}
if ($scanErrors.Count -gt 0 -or $verifyErrors.Count -gt 0) {
    Write-Host '注意: アクセスできず検索できなかった場所があります。'
}
Read-Host 'Enterキーで終了'
