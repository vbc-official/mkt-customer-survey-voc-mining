<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-customer-survey-voc-mining.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-customer-survey-voc-mining'
)

$ErrorActionPreference = 'Stop'
$SkillId = '174'
$SkillSlug = 'mkt-customer-survey-voc-mining'
$RepoUrl = 'https://github.com/vbc-official/mkt-customer-survey-voc-mining.git'

$RequiredInputs = @(
    @{ Field = 'Mục tiêu khai thác VoC'; Detail = 'Tìm lý do mua/từ chối mua, tìm ý tưởng bài viết mới, hay đo mức độ hài lòng (NPS/CSAT).' },
    @{ Field = 'Nguồn dữ liệu sẵn có'; Detail = 'File xuất tin nhắn CSKH, đánh giá trên sàn/Google Maps, bình luận bài viết, hoặc kết quả khảo sát gần đây.' },
    @{ Field = 'Kênh phát khảo sát (nếu làm mới)'; Detail = 'Link Google Form/Typeform gửi qua Zalo, Email hoặc khảo sát nhanh 1-2 câu ngay sau thanh toán.' },
    @{ Field = 'Nhóm khách hàng cần ưu tiên'; Detail = 'Khách mới mua lần đầu, khách VIP mua lại nhiều lần hay khách từng hỏi tư vấn nhưng chưa mua.' }
)
$Checklist = @(
    'Bộ câu hỏi khảo sát VoC chuẩn 5-7 câu (kèm lời mời tham gia khảo sát).',
    'Bảng tổng hợp & Mã hóa Insight theo 4 nhóm (Động lực - Rào cản - Kết quả - Điểm nghẽn).',
    'Kho 10+ cụm từ đắt giá nguyên bản của khách hàng kèm gợi ý chuyển thành Ad Hook / Headline / Chủ đề bài viết.',
    'Checklist ẩn danh dữ liệu và quy trình cập nhật kho VoC hàng quý.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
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
