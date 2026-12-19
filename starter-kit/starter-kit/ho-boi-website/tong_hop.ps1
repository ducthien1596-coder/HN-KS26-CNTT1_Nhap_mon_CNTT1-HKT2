# Script : tong_hop_ps1
# Tac gia: HOAN_THIEN
# Ngay tao : HOAN_THIEN
WRite-host "Dang tao bao cao ..."
"=== BAO CAO SU CO WEBSITE ===" > HOAN_THIEN
Get-Content HOAN_THIEN | Select-String "HOAN_THIEN" >> HOAN_THIEN
Get-Content HOAN_THIEN | Select-String "HOAN_THIEN" | Measure-object >> HOAN_THIEN
Write-Host "Hoan thanh!"
