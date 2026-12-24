# Tự động đẩy repo foodgo-requirements, tạo 19 Labels, 14 Issues (đầy đủ template + traceability)
param(
    [string]$Owner = "trangtran2308",
    [string]$RepoName = "foodgo-requirements"
)

$ErrorActionPreference = "Stop"
$Repo = "$Owner/$RepoName"
$Root = Split-Path -Parent $PSScriptRoot
$GhCmd = Get-Command gh -ErrorAction SilentlyContinue
if ($GhCmd) { $GhExe = $GhCmd.Source } else { $GhExe = "C:\Program Files\GitHub CLI\gh.exe" }
if (-not (Test-Path $GhExe)) { throw "Không tìm thấy gh CLI." }

function Invoke-Gh {
    param([Parameter(ValueFromRemainingArguments=$true)][string[]]$ArgsList)
    $out = & $GhExe @ArgsList
    if ($LASTEXITCODE -ne 0) { throw "gh failed: $($ArgsList -join ' ')" }
    return $out
}

function Create-IssueWithNumber {
    param([string]$Title, [string]$Body, [string[]]$Labels)
    $tmp = [System.IO.Path]::GetTempFileName()
    try {
        [System.IO.File]::WriteAllText($tmp, $Body, (New-Object System.Text.UTF8Encoding($false)))
        $cmd = @("issue", "create", "--repo", $Repo, "--title", $Title, "--body-file", $tmp)
        foreach ($l in $Labels) { $cmd += @("--label", $l) }
        $url = (Invoke-Gh @cmd).Trim()
        if ($url -match "/issues/(\d+)$") { return [int]$Matches[1] }
        throw "Không lấy được số issue từ URL: $url"
    } finally {
        Remove-Item $tmp -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "=== [1/4] Tạo & push repo $Repo ===" -ForegroundColor Cyan
$exists = $false
try { & $GhExe repo view $Repo 2>$null | Out-Null; if ($LASTEXITCODE -eq 0) { $exists = $true } } catch {}
if (-not $exists) {
    Invoke-Gh repo create $Repo --public --description "Quản lý yêu cầu & CI/CD + AI Pipeline cho dự án FoodGo"
}
git -C $Root push -u origin main

Write-Host "=== [2/4] Tạo 19 Labels ===" -ForegroundColor Cyan
$labels = Get-Content -Raw -Path "$PSScriptRoot\labels.json" -Encoding UTF8 | ConvertFrom-Json
foreach ($label in $labels) {
    Invoke-Gh label create $label.name --color $label.color --description $label.description --repo $Repo --force | Out-Null
}
Write-Host "   Đã tạo xong $($labels.Count) labels."

$existingIssues = (Invoke-Gh issue list --repo $Repo --state all --limit 100 --json "number,title") | ConvertFrom-Json
if ($existingIssues.Count -gt 0) {
    Write-Host "Repo đã có $($existingIssues.Count) issues — bỏ qua bước seed." -ForegroundColor Yellow
    exit 0
}

Write-Host "=== [3/4] Tạo 14 Issues (2 NEED + 4 FEAT + 5 UC + 3 SUPL) ===" -ForegroundColor Cyan
$ids = @{}

$ids["NEED-01"] = Create-IssueWithNumber "[FEAT] NEED-01: Tăng tốc trải nghiệm đặt món và thanh toán" @"
## NEED liên quan
- NEED ID: NEED-01

## Mô tả tính năng
Giúp khách hàng hoàn tất chọn quán, đặt món và thanh toán trong dưới 60 giây với tỉ lệ thanh toán lỗi < 0.2%.

## Acceptance Criteria
- [ ] Thời gian trung bình từ mở app đến tạo đơn thành công <= 60 giây.

## Phân loại Kano
Performance
"@ @("feature","NEED-01","P0-Critical","ready-for-dev")

$ids["NEED-02"] = Create-IssueWithNumber "[FEAT] NEED-02: Minh bạch hóa trạng thái giao hàng thời gian thực" @"
## NEED liên quan
- NEED ID: NEED-02

## Mô tả tính năng
Cho phép khách hàng theo dõi vị trí tài xế, thời gian giao dự kiến (ETA) và gửi đánh giá sau khi nhận món.

## Acceptance Criteria
- [ ] Giảm >= 40% lượt gọi CSKH hỏi đơn hàng đang ở đâu.

## Phân loại Kano
Delighter
"@ @("feature","NEED-02","P1-High","needs-analysis")

$ids["FEAT-01"] = Create-IssueWithNumber "[FEAT] FEAT-01: Tìm kiếm & Giỏ hàng" "## NEED liên quan`n- NEED ID: NEED-01`n`n## Mô tả tính năng`nTìm kiếm quán ăn/món ăn theo vị trí GPS, danh mục, mức giá và quản lý giỏ hàng.`n`n## Acceptance Criteria`n- [ ] Kết quả theo khoảng cách tăng dần kèm ETA.`n- [ ] Tính đúng tạm tính, phí giao hàng và mã giảm giá.`n`n## Phân loại Kano`nPerformance" @("feature","NEED-01","P0-Critical","in-progress")
$ids["FEAT-02"] = Create-IssueWithNumber "[FEAT] FEAT-02: Thanh toán trực tuyến" "## NEED liên quan`n- NEED ID: NEED-01`n`n## Mô tả tính năng`nHỗ trợ thanh toán qua ví điện tử (MoMo/ZaloPay), thẻ ngân hàng và COD.`n`n## Acceptance Criteria`n- [ ] Tự động đối soát trạng thái giao dịch trong <= 10 giây.`n`n## Phân loại Kano`nBasic" @("feature","NEED-01","P0-Critical","ready-for-dev")
$ids["FEAT-03"] = Create-IssueWithNumber "[FEAT] FEAT-03: Theo dõi đơn hàng GPS" "## NEED liên quan`n- NEED ID: NEED-02`n`n## Mô tả tính năng`nHiển thị bản đồ trực tiếp vị trí tài xế, lộ trình giao hàng và ETA cập nhật định kỳ.`n`n## Acceptance Criteria`n- [ ] Vị trí tài xế làm mới mỗi 5–10 giây khi đang giao.`n`n## Phân loại Kano`nDelighter" @("feature","NEED-02","P1-High","needs-analysis")
$ids["FEAT-04"] = Create-IssueWithNumber "[FEAT] FEAT-04: Thông báo & Đánh giá đơn hàng" "## NEED liên quan`n- NEED ID: NEED-02`n`n## Mô tả tính năng`nGửi push notification mỗi bước chuyển trạng thái đơn và cho phép chấm sao, nhận xét quán ăn/tài xế.`n`n## Acceptance Criteria`n- [ ] Push notification gửi trong <= 15 giây.`n`n## Phân loại Kano`nPerformance" @("feature","NEED-02","P2-Medium","needs-analysis")

$ids["UC-OD-01"] = Create-IssueWithNumber "[UC] UC-OD-01: Khách hàng tìm kiếm món ăn theo vị trí & bộ lọc" "## User Story`n**Là một** khách hàng, **tôi muốn** tìm quán ăn gần tôi và lọc theo loại món, giá, điểm đánh giá, **để** nhanh chóng chọn được bữa ăn phù hợp.`n`n## FEAT liên quan`n- FEAT ID: FEAT-01 (#$($ids['FEAT-01']))`n`n## Acceptance Criteria`n- [ ] Hiển thị quán trong bán kính 5 km mặc định.`n- [ ] Lọc đồng thời theo danh mục, mức giá, đánh giá >= 4 sao.`n`n## Main Flow`n1. Mở tìm kiếm -> 2. Nhập từ khóa/chọn bộ lọc -> 3. Xem danh sách kèm ETA.`n`n## Exception Flows`n1. **Không tìm thấy:** gợi ý mở rộng bán kính." @("use-case","NEED-01","P1-High","ready-for-dev")
$ids["UC-OD-02"] = Create-IssueWithNumber "[UC] UC-OD-02: Khách hàng thêm món vào giỏ và đặt đơn" "## User Story`n**Là một** khách hàng, **tôi muốn** thêm món kèm tùy chọn size/topping vào giỏ và đặt đơn, **để** nhà hàng nhanh chóng tiếp nhận và chuẩn bị món.`n`n## FEAT liên quan`n- FEAT ID: FEAT-01 (#$($ids['FEAT-01']))`n`n## Acceptance Criteria`n- [ ] Tự tính lại tổng tiền khi đổi số lượng/topping/voucher.`n- [ ] Chặn thêm món từ 2 nhà hàng khác nhau.`n`n## Main Flow`n1. Chọn món -> 2. Thêm vào giỏ -> 3. Kiểm tra địa chỉ/tổng tiền -> 4. Thanh toán.`n`n## Exception Flows`n1. **Quán đóng/hết món:** báo ngay trước khi đặt." @("use-case","NEED-01","P0-Critical","in-progress")
$ids["UC-PAY-01"] = Create-IssueWithNumber "[UC] UC-PAY-01: Khách hàng thanh toán qua ví điện tử / COD" "## User Story`n**Là một** khách hàng, **tôi muốn** chọn thanh toán bằng ví điện tử hoặc COD, **để** hoàn tất đơn hàng thuận tiện và an toàn.`n`n## FEAT liên quan`n- FEAT ID: FEAT-02 (#$($ids['FEAT-02']))`n`n## Acceptance Criteria`n- [ ] Không bao giờ trừ tiền 2 lần (idempotent).`n- [ ] Gửi đơn cho nhà hàng ngay sau xác nhận thanh toán.`n`n## Main Flow`n1. Chọn phương thức -> 2. Xác nhận -> 3. Nhận webhook -> 4. Hiển thị hóa đơn.`n`n## Exception Flows`n1. **Lỗi ví:** giữ giỏ hàng, cho phép đổi sang COD." @("use-case","NEED-01","P0-Critical","ready-for-dev")
$ids["UC-TRK-01"] = Create-IssueWithNumber "[UC] UC-TRK-01: Khách hàng xem vị trí tài xế theo thời gian thực" "## User Story`n**Là một** khách hàng, **tôi muốn** theo dõi vị trí tài xế và ETA trực tiếp trên bản đồ, **để** chủ động ra nhận hàng đúng lúc.`n`n## FEAT liên quan`n- FEAT ID: FEAT-03 (#$($ids['FEAT-03']))`n`n## Acceptance Criteria`n- [ ] Cập nhật tọa độ mỗi 5–10 giây.`n- [ ] Hiển thị các mốc trạng thái đơn.`n`n## Main Flow`n1. Mở đơn đang giao -> 2. Xem bản đồ & ETA.`n`n## Exception Flows`n1. **Mất GPS > 60s:** hiển thị tọa độ gần nhất kèm timestamp." @("use-case","NEED-02","P1-High","needs-analysis")
$ids["UC-REV-01"] = Create-IssueWithNumber "[UC] UC-REV-01: Khách hàng đánh giá món ăn và tài xế sau giao hàng" "## User Story`n**Là một** khách hàng, **tôi muốn** chấm điểm 1–5 sao và viết nhận xét cho quán và tài xế, **để** chia sẻ trải nghiệm và giúp cải thiện dịch vụ.`n`n## FEAT liên quan`n- FEAT ID: FEAT-04 (#$($ids['FEAT-04']))`n`n## Acceptance Criteria`n- [ ] Chỉ mở đánh giá trong vòng 7 ngày sau khi Đã giao.`n- [ ] Đính kèm tối đa 3 ảnh (<= 5MB/ảnh).`n`n## Main Flow`n1. Nhận thông báo -> 2. Chấm sao & nhận xét -> 3. Gửi.`n`n## Exception Flows`n1. **Quá 7 ngày:** ẩn nút đánh giá." @("use-case","NEED-02","P2-Medium","needs-analysis")

$ids["SUPL-P-01"] = Create-IssueWithNumber "[SUPL] SUPL-P-01: Hiệu năng tìm kiếm quán ăn" "## Loại SUPL`nPerformance (FURPS-P)`n`n## FEAT & UC liên quan`n- FEAT ID: FEAT-01 | UC: UC-OD-01 (#$($ids['UC-OD-01']))`n`n## Mô tả`nAPI tìm kiếm phản hồi <= 1.5s (p95) với 2.000 CCU giờ cao điểm trưa.`n`n## Acceptance Criteria`n- [ ] Load test k6/JMeter 2.000 CCU đạt p95 <= 1.5s." @("non-functional","FURPS-P","NEED-01","P1-High")
$ids["SUPL-R-01"] = Create-IssueWithNumber "[SUPL] SUPL-R-01: An toàn giao dịch thanh toán (Idempotency)" "## Loại SUPL`nReliability (FURPS-R)`n`n## FEAT & UC liên quan`n- FEAT ID: FEAT-02 | UC: UC-PAY-01 (#$($ids['UC-PAY-01']))`n`n## Mô tả`nSử dụng idempotency-key ngăn trừ tiền trùng lặp khi rớt mạng.`n`n## Acceptance Criteria`n- [ ] Gửi lặp 5 request cùng key chỉ tạo đúng 1 giao dịch." @("non-functional","FURPS-R","NEED-01","P0-Critical")
$ids["SUPL-U-01"] = Create-IssueWithNumber "[SUPL] SUPL-U-01: Tiện dụng đặt lại món cũ trên di động" "## Loại SUPL`nUsability (FURPS-U)`n`n## FEAT & UC liên quan`n- FEAT ID: FEAT-01 | UC: UC-OD-02 (#$($ids['UC-OD-02']))`n`n## Mô tả`nĐặt lại đơn hàng cũ trong <= 2 lần chạm trên màn hình 6 inch.`n`n## Acceptance Criteria`n- [ ] Usability test 5 người đạt 100% <= 2 chạm." @("non-functional","FURPS-U","NEED-01","P2-Medium")

Write-Host "=== [4/4] Cập nhật Task List traceability trên NEED & FEAT ===" -ForegroundColor Cyan
function Append-TaskList([int]$IssueNum, [string]$Heading, [string[]]$Lines) {
    $current = (Invoke-Gh issue view $IssueNum --repo $Repo --json body --jq '.body') -join "`n"
    $newBody = $current + "`n`n## $Heading`n" + ($Lines -join "`n")
    $tmp = [System.IO.Path]::GetTempFileName()
    try {
        [System.IO.File]::WriteAllText($tmp, $newBody, (New-Object System.Text.UTF8Encoding($false)))
        Invoke-Gh issue edit $IssueNum --repo $Repo --body-file $tmp | Out-Null
    } finally {
        Remove-Item $tmp -Force -ErrorAction SilentlyContinue
    }
}

Append-TaskList $ids["NEED-01"] "Task List các FEAT con" @(
    "- [ ] #$($ids['FEAT-01']) FEAT-01: Tìm kiếm & Giỏ hàng",
    "- [ ] #$($ids['FEAT-02']) FEAT-02: Thanh toán trực tuyến"
)
Append-TaskList $ids["NEED-02"] "Task List các FEAT con" @(
    "- [ ] #$($ids['FEAT-03']) FEAT-03: Theo dõi đơn hàng GPS",
    "- [ ] #$($ids['FEAT-04']) FEAT-04: Thông báo & Đánh giá đơn hàng"
)
Append-TaskList $ids["FEAT-01"] "Task List các UC con" @(
    "- [ ] #$($ids['UC-OD-01']) UC-OD-01: Khách hàng tìm kiếm món ăn",
    "- [ ] #$($ids['UC-OD-02']) UC-OD-02: Khách hàng thêm món vào giỏ và đặt đơn"
)
Append-TaskList $ids["FEAT-02"] "Task List các UC con" @("- [ ] #$($ids['UC-PAY-01']) UC-PAY-01: Khách hàng thanh toán ví điện tử / COD")
Append-TaskList $ids["FEAT-03"] "Task List các UC con" @("- [ ] #$($ids['UC-TRK-01']) UC-TRK-01: Khách hàng xem vị trí tài xế GPS")
Append-TaskList $ids["FEAT-04"] "Task List các UC con" @("- [ ] #$($ids['UC-REV-01']) UC-REV-01: Khách hàng đánh giá món ăn và tài xế")

Write-Host "HOÀN TẤT FOODGO! Đã tạo đủ 19 labels, 14 issues kèm traceability tại https://github.com/$Repo" -ForegroundColor Green
