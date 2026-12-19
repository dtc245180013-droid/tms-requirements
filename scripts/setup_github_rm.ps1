# Script tự động tạo Labels và Milestones trên GitHub bằng GitHub CLI (gh)
# Yêu cầu: Cài GitHub CLI (winget install GitHub.cli) và chạy `gh auth login`

param(
    [Parameter(Mandatory=$true)]
    [string]$Repo # Ví dụ: "Huyenxinh/tms-requirements"
)

$labels = @(
    @{ name="feature"; color="0E8A16"; desc="FEAT - Tính năng sản phẩm" },
    @{ name="use-case"; color="1D76DB"; desc="UC - Ca sử dụng" },
    @{ name="non-functional"; color="F9D0C4"; desc="SUPL - Yêu cầu phi chức năng" },
    @{ name="bug"; color="D73A4A"; desc="Bug report" },
    @{ name="change-request"; color="B60205"; desc="CR - Yêu cầu thay đổi" },
    @{ name="NEED-01"; color="0B2E59"; desc="Tự động hóa đăng ký môn" },
    @{ name="NEED-02"; color="0B2E59"; desc="Minh bạch thông tin đào tạo" },
    @{ name="NEED-03"; color="0B2E59"; desc="Cảnh báo học vụ sớm" },
    @{ name="P0-Critical"; color="B60205"; desc="Must-have, blocker" },
    @{ name="P1-High"; color="D93F0B"; desc="Must-have (nhưng không blocker)" },
    @{ name="P2-Medium"; color="FBCA04"; desc="Should-have" },
    @{ name="P3-Low"; color="0E8A16"; desc="Could-have / Nice-to-have" },
    @{ name="needs-analysis"; color="5319E7"; desc="Cần BA phân tích" },
    @{ name="ready-for-dev"; color="006B75"; desc="Đã sẵn sàng để dev code" },
    @{ name="in-progress"; color="FBCA04"; desc="Đang được thực hiện" },
    @{ name="blocked"; color="D73A4A"; desc="Bị chặn bởi dependency" },
    @{ name="FURPS-F"; color="BFDADC"; desc="Functionality" },
    @{ name="FURPS-U"; color="BFDADC"; desc="Usability" },
    @{ name="FURPS-R"; color="BFDADC"; desc="Reliability" },
    @{ name="FURPS-P"; color="BFDADC"; desc="Performance" },
    @{ name="FURPS-S"; color="BFDADC"; desc="Supportability" }
)

Write-Host "Creating labels on $Repo..."
foreach ($l in $labels) {
    gh label create $l.name --color $l.color --description $l.desc --repo $Repo --force
}

$milestones = @(
    @{ title="Phase 1 — MVP"; desc="Tháng 1-4: NEED-01 + FEAT-01, FEAT-02, FEAT-04, FEAT-00" },
    @{ title="Phase 2 — Enhanced"; desc="Tháng 5-8: NEED-02 + FEAT-03, FEAT-06" },
    @{ title="Phase 3 — Advanced"; desc="Tháng 9-12: NEED-03 + FEAT-05, FEAT-07" }
)

Write-Host "Creating milestones on $Repo..."
foreach ($m in $milestones) {
    gh api repos/$Repo/milestones -f title="$($m.title)" -f description="$($m.desc)"
}

Write-Host "Done!"
