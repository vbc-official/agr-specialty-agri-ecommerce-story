<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-specialty-agri-ecommerce-story.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-specialty-agri-ecommerce-story'
)

$ErrorActionPreference = 'Stop'
$SkillId = '400'
$SkillSlug = 'agr-specialty-agri-ecommerce-story'
$RepoUrl = 'https://github.com/vbc-official/agr-specialty-agri-ecommerce-story.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin đặc sản & USP'; Detail = 'Tên sản phẩm (tươi hay chế biến khô/đóng lọ), vùng trồng, chứng nhận (OCOP, VietGAP, Hữu cơ), giá bán lẻ mục tiêu và biên lợi nhuận gộp.' },
    @{ Field = 'Hồ sơ pháp lý gian hàng'; Detail = 'Giấy ĐKKD/HTX, Giấy chứng nhận ATTP, Bản tự công bố sản phẩm và giấy đăng ký nhãn hiệu (nếu vào Shopee Mall/TikTok Shop Mall).' },
    @{ Field = 'Năng lực đóng gói & vận chuyển'; Detail = 'Hạn sử dụng (Shelf-life), điều kiện bảo quản (nhiệt độ thường hay cần lạnh), quy cách đóng gói chống sốc hiện tại.' },
    @{ Field = 'Tài nguyên nội dung'; Detail = 'Hình ảnh/video thực tế tại vườn, quy trình thu hoạch, chế biến thủ công và gương mặt người nông dân/chủ thể.' }
)
$Checklist = @(
    'Khung Câu chuyện thương hiệu nông sản bản địa và Kịch bản video ngắn quay tại vườn',
    'Bảng Excel tính giá bán trên sàn TMĐT (bao gồm phí sàn, thuế, đóng gói và dự phòng hoàn)',
    'Quy trình đóng gói chuẩn (SOP) cho nông sản tươi và đặc sản lọ thủy tinh/khô',
    'Checklist hồ sơ pháp lý ATTP cần thiết để mở gian hàng chính hãng trên Shopee/TikTok Shop'
)

$WorkflowSteps = @(
    @{ Step = 'Hoàn thiện điều kiện pháp lý mở gian hàng thực phẩm trên sàn TMĐT'; Actions = @('Chuẩn bị đầy đủ Giấy chứng nhận cơ sở đủ điều kiện ATTP (hoặc cam kết ATTP theo quy định nếu thuộc diện miễn) và Bản tự công bố sản phẩm để đăng tải khi sàn kiểm duyệt ngành hàng Thực phẩm & Đồ uống.', 'Thiết kế bao bì và nhãn phụ có đầy đủ ngày sản xuất, hạn sử dụng, thành phần, hướng dẫn bảo quản và thông tin chịu trách nhiệm sản phẩm.') },
    @{ Step = 'Xây dựng Câu chuyện thương hiệu bản địa (Brand Storytelling) và Bộ ảnh chuẩn sàn'; Actions = @('Khai thác 3 trụ cột câu chuyện thật: Nguồn gốc thổ nhưỡng (''Từ vùng đất...''), Quy trình tử tế (''Thu hái đúng độ chín, không chất bảo quản...''), và Giá trị cộng đồng (''Mỗi đơn hàng đồng hành cùng X hộ nông dân'').', 'Sản xuất bộ ảnh sản phẩm rõ nét kèm ảnh chứng nhận (OCOP/VietGAP/Test kiểm nghiệm) và video ngắn 15-45 giây quay trực tiếp tại vườn/xưởng để chạy TikTok Shop và livestream tại vườn.') },
    @{ Step = 'Thiết kế cấu trúc giá sàn TMĐT (Pricing) và Combo tăng giá trị đơn (AOV)'; Actions = @('Tính giá bán trên sàn đã bao gồm đầy đủ: Phí sàn + Phí thanh toán + Phí Freeship Xtra + Thuế GTGT/TNCN/TNDN + Chi phí hộp carton/chống sốc + Dự phòng tỷ lệ hoàn hàng (2-5%).', 'Tạo các Combo dùng thử, Combo quà tặng đặc sản hoặc phân loại trọng lượng (250g, 500g, 1kg) để tối ưu phí vận chuyển và tăng giá trị đơn hàng trung bình.') },
    @{ Step = 'Chuẩn hóa quy trình đóng gói chống sốc và kiểm soát nông sản tươi đi tỉnh'; Actions = @('Đối với nông sản tươi (trái cây): chỉ bán online các loại chịu va đập khá (cam, bưởi, ổi, bơ xanh, xoài ương), bọc xốp lưới từng quả, dùng thùng carton 5 lớp có lỗ thoáng và bật kênh vận chuyển Hỏa tốc/Nhanh.', 'Đối với đặc sản chế biến/lọ thủy tinh: quấn xốp nổ tối thiểu 3 lớp, chèn vách ngăn carton và dán tem ''Hàng dễ vỡ - Thực phẩm xử lý ngay''.') },
    @{ Step = 'Vận hành CSKH, xử lý khiếu nại và mở rộng tệp khách hàng trung thành'; Actions = @('Thiết lập chính sách ''1 đổi 1 hoặc hoàn tiền ngay trong 24h nếu hàng hư hỏng do vận chuyển'' (kèm ảnh/video mở hộp) để nhận đánh giá 5 sao thay vì tranh cãi với khách.', 'Đính kèm thiệp cảm ơn có mã QR kể chuyện vùng trồng và hướng dẫn bảo quản/chế biến món ngon vào mỗi kiện hàng.') }
)
$Rules = @(
    'Công thức tính giá bán sàn TMĐT không bị lỗ: `Giá bán sàn = (Giá vốn + Chi phí đóng gói + Lợi nhuận mục tiêu) / (1 - % Phí sàn - % Phí thanh toán - % Phí Freeship/Voucher - % Thuế - % Dự phòng hoàn hàng)`.',
    'Quy tắc 3 giây đầu video bán nông sản: Phải đưa hình ảnh thật tại vườn/thu hoạch/cắt thử sản phẩm chín mọng lên ngay 3 giây đầu tiên trước khi giới thiệu giá.',
    'Ngưỡng an toàn vận chuyển nông sản tươi đường bộ: Thời gian giao hàng của đơn vị vận chuyển phải nhỏ hơn 50% thời gian chín/hư hỏng tự nhiên của sản phẩm ở nhiệt độ thường.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
