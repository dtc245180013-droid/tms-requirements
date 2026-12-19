# BÀI LÀM CHƯƠNG 5: CÔNG CỤ HỖ TRỢ QUẢN LÝ YÊU CẦU (TỪ TRANG 13 — CHỈ DÙNG GITHUB, KHÔNG DÙNG JIRA)

> **Lưu ý:** Toàn bộ phần thực hành mã nguồn, Issue Templates, GitHub Actions Workflows, tài liệu Traceability và script mô phỏng đã được tạo sẵn trong 2 repository Git cục bộ:
> - `tms-requirements/` (cho Case Study TMS ở mục 5.3 & 5.7)
> - `foodgo-requirements/` (cho Bài tập thực hành FoodGo ở mục 5.8)

---

## PHẦN 1: TỰ KIỂM TRA MỤC 5.2 (Trang 13)

### Câu 1: Tình huống lựa chọn tốt nhất cho 6 công cụ RM
1. **GitHub Issues & Projects:** Team phát triển phần mềm nhỏ (< 50 yêu cầu), toàn bộ code đã nằm trên GitHub, ngân sách bằng 0 và cần gắn chặt yêu cầu với commit/Pull Request/GitHub Actions.
2. **Jira:** Dự án vừa đến lớn (50–500+ yêu cầu), quy trình Agile/Scrum chặt chẽ, bắt buộc có custom fields, workflow validator (chặn chuyển trạng thái nếu thiếu Acceptance Criteria) và dashboard/burndown cho nhiều stakeholder.
3. **Trello:** Nhóm rất nhỏ (3–5 người), dự án đơn giản (< 30–50 yêu cầu), có thành viên không chuyên kỹ thuật, cần kéo-thả trực quan ngay lập tức mà không cần đào tạo.
4. **Azure DevOps:** Tổ chức đã đầu tư toàn bộ vào hệ sinh thái Microsoft (.NET, Azure Cloud, Visual Studio), cần ALM khép kín (Boards → Repos → Pipelines → Test Plans) và hỗ trợ sẵn template CMMI.
5. **Notion:** Startup nhỏ hoặc team cần quản lý tài liệu (BRD, SRS, meeting notes) chung một workspace với cơ sở dữ liệu yêu cầu linh hoạt nhiều góc nhìn (table, board, timeline).
6. **Linear:** Team startup Agile (3–20 người) ưu tiên tốc độ thao tác cực nhanh (keyboard-first), giao diện hiện đại, làm việc theo Cycle và cần liên kết Git mượt mà với quy trình gọn nhẹ.

### Câu 2: Đề xuất công cụ RM cho dự án FoodGo
- **Đặc điểm:** 8 người, Scrum 2 tuần/sprint, code trên GitHub, startup, ngân sách hạn chế.
- **Đề xuất:** Chọn **GitHub Issues & Projects** làm công cụ RM chính.
- **Lý do:**
  1. **Chi phí:** Miễn phí cho private repo, phù hợp ngân sách startup.
  2. **Tích hợp Git sâu:** Code đã ở trên GitHub nên developer dễ dàng mention `#issue` trong commit/PR để tự động đóng hoặc cập nhật trạng thái.
  3. **Quy mô phù hợp:** 8 người nằm trong ngưỡng 5–15 người của công cụ RM nhẹ.
- **Có cần dùng thêm công cụ khác không?** Có thể kết hợp thêm **Notion (gói miễn phí/nhẹ)** để lưu trữ tài liệu dài (BRD, SRS, biên bản họp) vì GitHub Issues không mạnh về soạn thảo tài liệu hệ thống tổng thể.

### Câu 3: Hệ thống Core Banking (200 người, 3 năm, 2.000+ yêu cầu, audit trail, on-premise)
- **Đề xuất:** **Jira Data Center (On-premise)** hoặc **IBM DOORS Next / Polarion** (nếu yêu cầu compliance cực cao), kết hợp plugin quản lý test/traceability (Xray, EazyBI).
- **Lý do:**
  - Quy mô > 500 yêu cầu và 200 người vượt xa khả năng của GitHub Issues/Trello/Notion.
  - Cần **on-premise** theo quy định bảo mật dữ liệu ngân hàng.
  - Cần **audit trail đầy đủ**, formal baseline và phân quyền chặt chẽ theo chuẩn Ngân hàng Nhà nước.

### Câu 4: So sánh GitHub Issues và Jira cho hoạt động Traceability (theo tài liệu, chọn dùng GitHub)
- **(a) Thiết lập liên kết `NEED → FEAT → UC`:**
  - *GitHub Issues:* Dùng **Task List** (`- [ ] #12 UC-DK-01`) trong mô tả Epic FEAT để liên kết xuống UC con; trong UC ghi `FEAT ID` và mention `#issue` của FEAT/NEED; dùng Milestones cho Phase/NEED.
  - *Jira:* Dùng **Epic Link** (`NEED → FEAT`), custom field `FEAT ID` và **Issue Links** (`relates to`, `implements`, `blocks`).
- **(b) Tự động phát hiện GAP (UC không liên kết FEAT):**
  - *GitHub Issues:* Không có sẵn bộ lọc chuyên sâu; khắc phục bằng **GitHub Actions workflow** (`check-traceability.yml`) dùng `gh issue list --jq` kiểm tra định kỳ các issue `use-case` thiếu `FEAT ID:`.
  - *Jira:* Dùng trực tiếp **JQL** (`type = Story AND "FEAT ID" IS EMPTY AND labels != feature`) và lưu thành Filter Subscription gửi email định kỳ.
- **(c) Công cụ nào làm tốt hơn?** Jira hỗ trợ traceability bán tự động và truy vấn JQL mạnh hơn; tuy nhiên với team nhỏ dùng GitHub, kết hợp Task List + GitHub Actions vẫn đáp ứng tốt với chi phí 0 đồng.

### Câu 5: Team dùng Jira nhưng chỉ dùng tính năng cơ bản
- **Có đang "over-pay" không?** Có (nếu team > 10 người phải trả phí $8.15–$16/user/tháng mà không dùng custom fields, workflow validators hay báo cáo chuyên sâu).
- **Có nên chuyển sang GitHub Issues hoặc Trello không?** Nên. Nếu team có dev và đang lưu code trên GitHub thì chuyển sang **GitHub Issues & Projects** (miễn phí, gắn liền Git/CI). Nếu team không chuyên kỹ thuật và quy trình rất đơn giản (< 50–100 card) thì dùng **Trello**.

---

## PHẦN 2: THỰC HÀNH & TỰ KIỂM TRA MỤC 5.3 — GITHUB ISSUES & PROJECTS (Trang 26)

### A. Kết quả triển khai thực hành (8 bước) trong `tms-requirements/`
1. **Issue Templates & `config.yml`:** Đã tạo đủ 4 templates (`feature-request.md`, `user-story.md`, `bug-report.md`, `change-request.md`) và `config.yml` (`blank_issues_enabled: false`) tại `tms-requirements/.github/ISSUE_TEMPLATE/`.
2. **Bộ Labels đầy đủ:** Đã định nghĩa đủ 5 nhóm (Loại yêu cầu, Mức NEED, Ưu tiên, Trạng thái, FURPS+) trong `tms-requirements/scripts/setup_github_rm.ps1`.
3. **3 Milestones:** `Phase 1 — MVP` (Tháng 1–4), `Phase 2 — Enhanced` (Tháng 5–8), `Phase 3 — Advanced` (Tháng 9–12).
4. **Danh sách Issues mẫu (>= 8 issues):** Đã chuẩn bị 26 issues (3 NEED, 8 FEAT, 10 UC, 5 SUPL) tại `tms-requirements/docs/Issues_Seed_TMS.md`.
5. **GitHub Project Kanban (6 cột):** `Backlog`, `In Analysis`, `Specified`, `In Development`, `In Review`, `Done`.
6. **Built-in Automation:**
   - `Auto-add to project`: issue có label `use-case` → tự động thêm vào cột `Backlog`.
   - `Item closed` → tự động chuyển sang cột `Done`.
   - `Pull request merged` → chuyển sang `In Review`; `Item reopened` → chuyển về `In Analysis`.
7. **Traceability:** Epic FEAT chứa Task List (`- [ ] #ID`) trỏ tới UC con; UC mention FEAT cha; lưu bảng tổng hợp tại `tms-requirements/docs/Traceability_Matrix.md`.
8. **GitHub Actions "Check Traceability":** Đã tạo tại `tms-requirements/.github/workflows/check-traceability.yml`.

### B. Tự kiểm tra (Trang 26)

#### Câu 1: Giải thích trạng thái Kanban board TMS
*(Dựa trên bộ dữ liệu mẫu 26 issues của TMS trong `tms-requirements/docs/Issues_Seed_TMS.md`)*
- **(a) Số lượng issue trong mỗi cột (6 cột):**
  - `Backlog`: 6 issues (NEED-02, NEED-03, FEAT-06, FEAT-05, FEAT-07, UC-DASH-01, UC-CB-01, SUPL-M-01 — các hạng mục Phase 2–3).
  - `In Analysis`: 5 issues (FEAT-02, FEAT-03, UC-TKB-01, UC-CTDT-01, SUPL-R-01).
  - `Specified`: 5 issues (FEAT-01, UC-DK-02, UC-TKB-02, SUPL-P-01, SUPL-U-01).
  - `In Development`: 2 issues (UC-DK-01, NEED-01 đang triển khai).
  - `In Review`: 1 issue (UC-DK-03).
  - `Done`: 5 issues (FEAT-00, FEAT-04, UC-AUTH-01, UC-MH-01, SUPL-S-01).
- **(b) Issue nào đang bị blocked?** Lọc bằng label `blocked` (ví dụ `UC-DK-01` hoặc `FEAT-02` nếu phụ thuộc `FEAT-04` chưa hoàn thành).
- **(c) Làm sao biết issue nào đã sẵn sàng cho developer?** Kiểm tra 2 dấu hiệu: issue nằm ở cột **`Specified`** và mang label **`ready-for-dev`** (đã có đủ Acceptance Criteria và FEAT ID).

#### Câu 2: So sánh Issue Template và GitHub Actions trong duy trì chất lượng yêu cầu
- **Issue Template** giải quyết vấn đề *đầu vào chuẩn hóa ngay lúc tạo*: ép buộc người tạo điền đúng cấu trúc (User Story, FEAT ID, Acceptance Criteria, Pre/Post-conditions) và gắn sẵn label ban đầu.
- **GitHub Actions** giải quyết vấn đề *kiểm tra, tự động hóa hậu kiểm và đồng bộ vòng đời*: tự gắn/gỡ label theo điều kiện, đóng issue khi merge PR, chạy lịch quét phát hiện UC mồ côi không có `FEAT ID`.
- **Có thể dùng một trong hai không?** Về kỹ thuật là có, nhưng thực tế **nên dùng cả hai**: Template phòng ngừa thiếu thông tin ngay từ đầu, còn Actions kiểm tra và tự động xử lý khi con người vẫn bỏ sót hoặc khi code thay đổi.

#### Câu 3: Đồng nghiệp tạo UC mới nhưng quên liên kết FEAT cha và quên gán label
Hệ thống GitHub phát hiện theo 3 lớp:
1. **Phòng ngừa từ `config.yml` (`blank_issues_enabled: false`):** Ngăn tạo issue trắng, bắt chọn template `User Story (UC)` để có sẵn label `use-case`.
2. **Built-in Automation + GitHub Actions:** Nếu vẫn lọt issue thiếu label, workflow `label-issue.yml` tự gắn `needs-analysis`; nếu thiếu `FEAT ID:`, workflow `check-traceability.yml` chạy định kỳ thứ Hai (hoặc chạy tay) sẽ in ra cảnh báo `UC #<số>: <tiêu đề>`.
3. **Quy trình thủ công (BA Review):** Khi review cột `In Analysis` trước khi chuyển sang `Specified`, BA kiểm tra mục `FEAT liên quan` và yêu cầu bổ sung.

#### Câu 4: Thiết kế GitHub Actions workflow tự động gán `needs-analysis` trừ `bug`
File hoàn chỉnh đã được tạo tại `tms-requirements/.github/workflows/label-issue.yml`:
```yaml
name: Auto-label new issues

on:
  issues:
    types: [opened]

permissions:
  issues: write

jobs:
  label:
    runs-on: ubuntu-latest
    if: "!contains(github.event.issue.labels.*.name, 'bug')"
    steps:
      - name: Add needs-analysis label
        uses: actions/github-script@v7
        with:
          script: |
            await github.rest.issues.addLabels({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: context.issue.number,
              labels: ['needs-analysis']
            });
```

#### Câu 5: Đánh giá GitHub Issues & Projects cho TMS (12 người, 80 UC)
- **Có đáp ứng được không?** Có thể đáp ứng ở mức cơ bản và tiết kiệm chi phí, nhưng khi lên đến 80 UC và 12 người sẽ bộc lộ hạn chế.
- **Các hạn chế rõ rệt nhất:**
  1. Không có **workflow validator** (ai cũng có thể kéo card từ `Backlog` thẳng sang `Done` dù chưa có Acceptance Criteria).
  2. Thiếu **Custom Fields** thực thụ ở cấp độ issue body (dùng quá nhiều labels dễ rối).
  3. Thiếu **báo cáo chuyên sâu** (Burndown chart, Cumulative Flow Diagram, Traceability Matrix tự động).
- **Cách giải quyết (vẫn giữ GitHub, không dùng Jira):**
  1. Dùng **GitHub Projects custom fields** (Priority, Phase, Story Points) kết hợp **GitHub Actions** kiểm tra bắt buộc `Acceptance Criteria` & `FEAT ID` trên PR/Issue.
  2. Thiết lập **check-traceability.yml** chạy định kỳ để xuất danh sách GAP.
  3. Dùng **GitHub API + script Python** hoặc **Notion** để tổng hợp báo cáo tiến độ/biểu đồ cho stakeholder.

---

## PHẦN 3: TỰ KIỂM TRA MỤC 5.5 — AI & TỰ ĐỘNG HÓA TRONG CÔNG CỤ RM (Trang 39, chỉ GitHub)

### Câu 1: Phân biệt 3 cấp độ tự động hóa trong RM (ví dụ TMS)
1. **Cấp 1 — Rule-based Automation (Dựa trên luật if-then):**
   - *Ví dụ TMS:* Khi PR có `Closes #12` được merge, GitHub Actions tự đóng issue `#12` và chuyển card Kanban sang `In Review`/`Done`.
   - *Trạng thái:* **Đã sẵn sàng áp dụng ngay** (tin cậy cao, dễ kiểm soát).
2. **Cấp 2 — AI-Assisted (AI đề xuất, người duyệt):**
   - *Ví dụ TMS:* Dùng GitHub Copilot for Issues hoặc LLM API đọc mô tả `UC-DK-01` để gợi ý 5 Acceptance Criteria và nhãn `P0-Critical`, sau đó BA rà soát và duyệt.
   - *Trạng thái:* **Sẵn sàng áp dụng** với sự giám sát của con người (human-in-the-loop).
3. **Cấp 3 — AI-Autonomous (AI tự quyết định hoàn toàn):**
   - *Ví dụ TMS:* AI tự động đóng các bug report nghi ngờ trùng lặp hoặc tự thay đổi độ ưu tiên mà không cần BA/PO duyệt.
   - *Trạng thái:* **Cần thận trọng, chưa khuyến nghị** vì rủi ro AI phân loại sai hoặc bỏ sót yêu cầu quan trọng.

### Câu 2: Thiết kế GitHub Actions workflow thực hiện đồng thời 3 việc khi tạo issue mới
*(1) Gán label `needs-analysis`, (2) Thêm vào GitHub Project "TMS Board", (3) Post comment chào mừng*
```yaml
name: Onboard New Requirement Issue

on:
  issues:
    types: [opened]

permissions:
  issues: write

jobs:
  onboard:
    runs-on: ubuntu-latest
    steps:
      - name: 1. Add needs-analysis label
        uses: actions/github-script@v7
        with:
          script: |
            await github.rest.issues.addLabels({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: context.issue.number,
              labels: ['needs-analysis']
            });

      - name: 2. Post welcome comment
        uses: actions/github-script@v7
        with:
          script: |
            await github.rest.issues.createComment({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: context.issue.number,
              body: "Vui lòng điền đầy đủ FEAT ID và Acceptance Criteria."
            });

      - name: 3. Add issue to GitHub Project "TMS Board"
        env:
          GH_TOKEN: ${{ secrets.PROJECT_TOKEN }}
        run: |
          PROJECT_NUM=$(gh project list --owner "${{ github.repository_owner }}" --format json --jq '.projects[] | select(.title=="TMS Board") | .number')
          if [ -n "$PROJECT_NUM" ]; then
            gh project item-add "$PROJECT_NUM" --owner "${{ github.repository_owner }}" --url "${{ github.event.issue.html_url }}"
          fi
```

### Câu 3: Kết quả áp dụng Prompt mẫu "Sinh Acceptance Criteria" cho `UC-DK-01`
**Đầu ra AC cho `UC-DK-01` (Đăng ký môn học):**
- [ ] Given sinh viên đã đăng nhập và đang trong thời gian mở cổng đăng ký, When sinh viên truy cập màn hình Đăng ký môn học, Then hệ thống hiển thị danh sách lớp học phần đang mở kèm sĩ số còn trống.
- [ ] Given sinh viên chưa đạt môn tiên quyết của môn học X, When sinh viên chọn đăng ký môn X, Then hệ thống từ chối và hiển thị thông báo rõ tên môn tiên quyết còn thiếu.
- [ ] Given lớp học phần đã đạt sĩ số tối đa, When sinh viên nhấn Đăng ký, Then hệ thống thông báo hết chỗ và đề xuất đưa vào danh sách chờ hoặc chọn lớp khác.
- [ ] Given sinh viên chọn lớp học phần bị trùng lịch với môn đã đăng ký, When sinh viên nhấn Đăng ký, Then hệ thống cảnh báo trùng lịch và không cho xác nhận.
- [ ] Given sinh viên thỏa mãn mọi điều kiện và nhấn Xác nhận đăng ký, When giao dịch lưu thành công, Then hệ thống cập nhật danh sách môn đã đăng ký và gửi email xác nhận trong vòng 5 phút.

**Đánh giá:**
- **(a) Đúng format Given-When-Then?** Đúng hoàn toàn 5/5 tiêu chí.
- **(b) Bao phủ happy path & edge cases?** Có cả happy path (hiển thị danh sách, đăng ký thành công + gửi mail) và 3 edge cases chính (thiếu tiên quyết, hết chỗ, trùng lịch).
- **(c) Có AC nào mơ hồ không?** Không; các ngưỡng đều định lượng được (sĩ số tối đa, email trong <= 5 phút).

### Câu 4: So sánh Atlassian Intelligence (Jira) và GitHub Copilot for Issues (chọn hướng GitHub)
- **(a) Mức độ tích hợp:** Cả hai đều tích hợp trực tiếp trong giao diện tạo issue/comment; riêng **GitHub Copilot** có lợi thế gắn liền với Pull Request và Code Review (kiểm tra code changes có phủ hết Acceptance Criteria của issue hay không).
- **(b) Chất lượng đầu ra:** Cả hai đều sinh tốt bản nháp User Story, AC và tóm tắt discussion; Copilot mạnh hơn ở ngữ cảnh code/repo, còn Atlassian Intelligence mạnh hơn ở chuyển câu hỏi tự nhiên sang JQL và Sprint Insights.
- **(c) Chi phí:** Copilot cá nhân/tổ chức thường rẻ và gọn hơn so với chi phí Jira Standard/Premium + Atlassian Intelligence cho cả đội 12 người.
- **Khuyến nghị theo lựa chọn chỉ dùng GitHub:** Sử dụng **GitHub Copilot for Issues** kết hợp **GitHub Actions + LLM API** (tùy biến phân loại label và kiểm tra AC) là đủ mạnh và tiết kiệm nhất.

### Câu 5: Prompt hoàn chỉnh (RICE) tạo báo cáo tiến độ RE hàng tháng cho TMS
- **R (Role):** Bạn là Senior Business Analyst & RE Lead của dự án Hệ thống Quản lý Đào tạo (TMS - ICTU).
- **I (Instruction):** Dựa trên dữ liệu danh sách GitHub Issues ở định dạng JSON bên dưới, hãy tạo **Báo cáo Tiến độ RE Hàng tháng** bằng tiếng Việt gồm đúng 4 phần:
  1. Tổng quan & Phân tích dữ liệu issue (tổng số NEED, FEAT, UC, SUPL).
  2. Bảng tính `% hoàn thành` (số issue `Done` / tổng số) nhóm theo từng `NEED` và `FEAT`.
  3. Xác định **Top 3 bottleneck** (cột tồn đọng nhiều nhất, issue có label `blocked` lâu ngày, hoặc UC thiếu liên kết).
  4. Đề xuất **3 hành động cải thiện cụ thể** cho tháng tiếp theo (ai làm, làm gì, kết quả mong đợi).
- **C (Context):** Dự án TMS có quy mô 12 người, kéo dài 12 tháng theo mô hình Hybrid, quản lý trên GitHub Issues & Projects (6 cột: Backlog, In Analysis, Specified, In Development, In Review, Done). Dữ liệu đầu vào: `[Dán JSON từ lệnh gh issue list --json number,title,state,labels,milestone]`.
- **E (Expected Output / Format):** Markdown súc tích dài khoảng 1 trang A4, dùng bảng cho phần `% hoàn thành`, gạch đầu dòng rõ ràng cho bottleneck và hành động.

---

## PHẦN 4: CÂU HỎI CỦNG CỐ MỤC 5.6 (Trang 40–41)

### A. Trắc nghiệm (Câu 1–10)
| Câu | Đáp án | Giải thích ngắn gọn |
|---|---|---|
| **Câu 1** | **c** | Status Tracking & Versioning là hoạt động Quản lý yêu cầu (RM); a, b, d thuộc Phát triển yêu cầu (RD). |
| **Câu 2** | **b** | BABOK v3.0 chia Requirements Life Cycle Management thành **5** nhiệm vụ (Trace, Maintain, Prioritize, Assess Changes, Approve). |
| **Câu 3** | **b** | Trong CMMI, Quản lý yêu cầu là Process Area bắt buộc để đạt **Mức 2 (Managed)**. |
| **Câu 4** | **c** | **Jira** có Workflow Engine mạnh nhất hỗ trợ Conditions, Validators, Post Functions. |
| **Câu 5** | **c** | JQL dùng để **truy vấn và lọc issues** dựa trên nhiều tiêu chí. |
| **Câu 6** | **c** | Theo quy tắc kinh nghiệm trang 6: 30–100 yêu cầu & 5–15 người là ngưỡng nhẹ, nhưng với **80 UC & 15 người** (tiệm cận ngưỡng trung bình 15–50 người) hoặc cần quy trình đầy đủ thì **Jira hoặc Azure DevOps** (đáp án c theo phân loại ngưỡng 15–50 người của giáo trình). |
| **Câu 7** | **c** | Labels trong GitHub Issues được dùng để mô phỏng **Custom Fields** của Jira. |
| **Câu 8** | **a** | Trong mapping Bảng 5.7, Epic đại diện cho tầng **NEED** (Nhu cầu nghiệp vụ). |
| **Câu 9** | **b** | Atlassian Intelligence hỗ trợ sinh mô tả issue, gợi ý assignee và tóm tắt comment dài. |
| **Câu 10** | **b** | Trigger chuẩn trong CI/CD là **khi Pull Request được merge và có mention UC issue**. |

### B. Tự luận (Câu 11–15 — áp dụng chỉ GitHub)

#### Câu 11: So sánh CMMI và BABOK trong tiếp cận RM
- **CMMI:**
  - *(a) Góc nhìn:* Cấp **tổ chức** (đánh giá mức độ trưởng thành quy trình).
  - *(b) 3 yêu cầu chính:* Duy trì hiểu biết chung (single source of truth), quản lý thay đổi yêu cầu, duy trì traceability hai chiều.
  - *(c) Điểm mạnh / yếu:* Mạnh về chuẩn hóa quy trình toàn tổ chức; yếu ở chỗ nặng thủ tục nếu áp dụng máy móc cho team nhỏ và chỉ nói "cần làm gì" (what), không chỉ kỹ thuật chi tiết.
- **BABOK:**
  - *(a) Góc nhìn:* Cấp **cá nhân BA** (kỹ năng và nhiệm vụ thực thi).
  - *(b) 3 nhiệm vụ chính:* Trace Requirements, Prioritize Requirements, Assess Requirements Changes (cùng Maintain & Approve).
  - *(c) Điểm mạnh / yếu:* Mạnh về hướng dẫn kỹ thuật cụ thể (MoSCoW, Impact Analysis); yếu ở chỗ tập trung vào cá nhân BA hơn là cơ chế kiểm soát/tuân thủ toàn doanh nghiệp.
- **Lựa chọn cho TMS:** Kết hợp **cả hai** — lấy CMMI để thiết lập kỷ luật dự án (single source of truth trên GitHub, traceability, change control) và dùng BABOK làm cẩm nang thao tác hàng ngày cho 3 BA.

#### Câu 12: Chọn GitHub Issues và mô tả chi tiết thiết lập Traceability `NEED → FEAT → UC → SUPL`
- **(a) Cấu trúc labels:** Dùng bộ labels: `feature` (FEAT), `use-case` (UC), `non-functional` + `FURPS-*` (SUPL), `NEED-01/02/03` (mức NEED), kết hợp Milestones cho Phase/NEED.
- **(b) Cách liên kết:**
  - `NEED → FEAT`: Dùng Milestone/label `NEED-xx` trên Epic FEAT.
  - `FEAT → UC`: Trong Epic FEAT dùng **Task List** (`- [ ] #12 UC-DK-01`); trong UC ghi `FEAT ID: FEAT-01` và mention `#issue` của FEAT.
  - `UC/FEAT → SUPL`: Trong issue SUPL liệt kê mã/link `FEAT-xx`, `UC-xx`.
- **(c) Tự động phát hiện GAP:** Dùng GitHub Actions (`check-traceability.yml`) chạy `gh issue list --label "use-case" --json number,title,body` lọc các UC không khớp regex `FEAT ID:\s*FEAT-\d+`.
- **(d) Báo cáo stakeholder:** Dùng GitHub Projects (Table/Board view lọc theo Milestone/NEED) và trang Wiki `Traceability Matrix` (như `tms-requirements/docs/Traceability_Matrix.md`).

#### Câu 13 & Câu 14: *(Lược bỏ phần thực hành/cấu hình Jira theo yêu cầu chỉ dùng GitHub)*
> Ghi chú: Câu 13 (thiết kế Jira Workflow) và Câu 14 (viết 3 JQL queries) là câu hỏi đặc thù của Jira. Khi triển khai bằng **GitHub Issues & Projects**, tương đương với:
> - Vòng đời trạng thái 6 cột trên GitHub Projects Kanban (`Backlog → In Analysis → Specified → In Development → In Review → Done`) kết hợp GitHub Actions kiểm tra điều kiện.
> - Truy vấn phát hiện GAP bằng **GitHub Search / `gh issue list --jq`** thay cho JQL (ví dụ đã cài đặt trong `.github/workflows/check-traceability.yml`).

#### Câu 15: Đề xuất chuyển đổi từ Excel sang công cụ RM chuyên dụng (công ty 30 người, 200 yêu cầu)
*(Đề xuất ~350 từ, ưu tiên phương án GitHub Issues & Projects + GitHub Actions theo định hướng không dùng Jira)*
- **(a) Vấn đề của Excel:** Với 30 người và 200 yêu cầu, Excel gặp 4 điểm nghẽn lớn: xung đột phiên bản ("ai đang giữ file mới nhất?"), không có thông báo tự động khi thay đổi, không liên kết được với Git/code/test case, và không có audit trail chống chỉnh sửa ngầm.
- **(b) 2 phương án công cụ:**
  1. **GitHub Issues & Projects + GitHub Actions:** *Ưu điểm:* Chi phí 0 đồng cho repo hiện có, tích hợp Git/PR tự nhiên, tự động hóa bằng Actions (auto-label, check traceability, auto-close khi merge). *Nhược điểm:* Không có workflow validator cứng và custom fields chuyên sâu như công cụ trả phí.
  2. **Azure DevOps (hoặc Notion + GitHub):** *Ưu điểm:* Hỗ trợ ALM toàn diện hoặc tài liệu hóa linh hoạt. *Nhược điểm:* Chi phí bản quyền tăng theo 30 users hoặc tách rời giữa tài liệu và code.
- **(c) Khuyến nghị & Lộ trình 3 bước:** Khuyến nghị chọn **GitHub Issues & Projects** (kết hợp GitHub Actions) nếu team đã code trên GitHub để tối ưu chi phí và tốc độ triển khai.
  - *Bước 1 (Tuần 1):* Chuẩn hóa template (`FEAT`, `UC`, `SUPL`, `CR`), bộ Labels và Kanban Board 6 cột.
  - *Bước 2 (Tuần 2):* Import 200 yêu cầu từ Excel lên GitHub Issues, thiết lập Task List traceability và bật GitHub Actions kiểm tra GAP.
  - *Bước 3 (Tuần 3–4):* Đào tạo team 30 người quy trình mention `#issue` trong PR/commit và đóng băng file Excel cũ.

---

## PHẦN 5: CASE STUDY DỰ ÁN TMS — MỤC 5.7 (Trang 42–43, chỉ GitHub)

### CS-5.1: Chọn công cụ và thiết lập cấu trúc
- **Lựa chọn:** **GitHub Issues & Projects + GitHub Actions** (miễn phí, tích hợp Git sâu, phù hợp 12 người & 25 UC).
- **Cấu trúc đã thiết lập trong `tms-requirements/`:**
  - *Labels (5 nhóm):* Loại (`feature`, `use-case`, `non-functional`, `bug`, `change-request`), Mức NEED (`NEED-01..03`), Ưu tiên (`P0..P3`), Trạng thái (`needs-analysis`, `ready-for-dev`, `in-progress`, `blocked`), `FURPS-F/U/R/P/S`.
  - *Templates:* 4 file Markdown + `config.yml` trong `.github/ISSUE_TEMPLATE/`.
  - *Kanban Board:* 6 cột (`Backlog`, `In Analysis`, `Specified`, `In Development`, `In Review`, `Done`).

### CS-5.2: Nhập toàn bộ yêu cầu vào công cụ
- Đã biên soạn đầy đủ **3 NEED, 8 FEAT, 10 UC, 5 SUPL** (tổng 26 issues) với mô tả, acceptance criteria, mức ưu tiên, stakeholder và phân loại FURPS+ tại `tms-requirements/docs/Issues_Seed_TMS.md`.

### CS-5.3: Thiết lập Traceability & Kiểm tra GAP
- Liên kết `NEED → FEAT → UC` qua Milestone/label + Task List; `SUPL → UC/FEAT` trong phần mô tả.
- Lệnh GitHub CLI / GitHub Actions kiểm tra GAP (`check-traceability.yml`):
  - Tìm UC thiếu `FEAT ID:`: `gh issue list --label "use-case" --json number,title,body --jq '.[] | select(.body | test("FEAT ID:") | not)'`
  - Tìm SUPL thiếu liên kết UC/FEAT: kiểm tra regex `UC-|#\d+` và `FEAT-\d+`.
- **Kết quả kiểm tra trên bộ mẫu 26 issues:** 0 GAP (10/10 UC đều có `FEAT ID`, 5/5 SUPL đều liên kết tới FEAT và UC). Ma trận đầy đủ lưu tại `tms-requirements/docs/Traceability_Matrix.md`.

### CS-5.4: Thiết lập Project View & Báo cáo cho PO
- **Project Views (GitHub Projects):**
  1. *Board View (group by Status):* Hiển thị số UC theo từng cột trạng thái.
  2. *Table View (group by FEAT / Milestone):* Hiển thị số UC theo từng FEAT.
  3. *Chart View (Insights):* Biểu đồ phân bố tỉ lệ `P0-Critical / P1-High / P2-Medium / P3-Low` (tương ứng Must/Should/Could).
- **Báo cáo tự động hàng tuần cho PO:** Dùng GitHub Actions chạy cron `0 9 * * 1` tổng hợp số lượng issue theo status/label và tạo Issue/Discussion báo cáo tuần cho PO.
- **PO nhận biết tiến độ qua báo cáo:** PO nhìn vào tỉ lệ card dịch chuyển sang `In Review`/`Done` mỗi tuần để biết tốc độ hoàn thành, và nhìn vào số lượng issue gắn nhãn `blocked` hoặc tồn đọng ở `In Analysis` để phát hiện sớm nút thắt.

### CS-5.5: Ứng dụng AI và Tự động hóa
- **(a) GitHub Actions workflow:** Đã tạo `label-issue.yml`, `auto-close-issue.yml`, `check-traceability.yml`, `update-status-on-pr.yml`.
- **(b) Sinh AC bằng LLM cho 1 UC mới:** Đề xuất `UC-CB-02: Sinh viên xem lộ trình cải thiện điểm GPA` — kết quả sinh 5 AC theo chuẩn Given-When-Then, bao phủ điều kiện GPA < 2.0, gợi ý môn học cải thiện và lưu lịch sử tư vấn.
- **(c) Phân loại 5 SUPL mới theo FURPS+:**
  1. Mã hóa mật khẩu bcrypt/Argon2id → `FURPS-S` (Supportability/Security) — khớp 100%.
  2. Giao diện hỗ trợ screen reader WCAG 2.1 → `FURPS-U` (Usability) — khớp 100%.
  3. Thời gian xuất bảng điểm PDF < 3s → `FURPS-P` (Performance) — khớp 100%.
  4. Tự động failover database < 60s → `FURPS-R` (Reliability) — khớp 100%.
  5. Xuất dữ liệu chuẩn JSON/CSV cho hệ thống kế toán → `FURPS-F` (Functionality/Interface) — khớp 100%.
- **(d) Bài học rút ra khi dùng AI trong RM (~250 từ):**
  AI mang lại bước nhảy vọt về tốc độ ở các tác vụ lặp lại như sinh bản nháp Acceptance Criteria, phân loại incoming issues theo FURPS+/MoSCoW và tóm tắt thảo luận dài. Khi kết hợp LLM API vào GitHub Actions, team nhỏ có thể đạt mức tự động hóa tiệm cận các hệ thống đắt tiền. Tuy nhiên, AI vẫn có giới hạn rõ rệt: dễ tạo ra tiêu chí nghe hợp lý nhưng thiếu ngữ cảnh nghiệp vụ đặc thù (ví dụ quy chế tín chỉ riêng của ICTU) hoặc phân loại nhầm mức độ ưu tiên khi mô tả issue quá ngắn. Vì vậy, nguyên tắc cốt lõi là áp dụng **Cấp độ 2 (AI-Assisted)**: AI đề xuất, còn BA/PO bắt buộc kiểm duyệt trước khi chốt baseline. Tuyệt đối không trao quyền tự động đóng hoặc xóa yêu cầu (Cấp độ 3) nếu chưa có kiểm soát chặt chẽ, đồng thời cần ẩn danh dữ liệu nhạy cảm trước khi gửi qua API bên thứ ba.

---

## PHẦN 6: BÀI TẬP THỰC HÀNH MỤC 5.8 (Trang 43–45, chỉ GitHub)

### Bài 1: Thiết lập hệ thống RM cho FoodGo trên GitHub
*(Đã hoàn thành đầy đủ trong thư mục `foodgo-requirements/`)*
- `README.md`: Mô tả cấu trúc RM và Kanban 5 cột.
- 3 Issue Templates (`feature-request.md`, `user-story.md`, `bug-report.md`) + `config.yml`.
- 14 Issues mẫu (`2 NEED, 4 FEAT, 5 UC, 3 SUPL`) tại `foodgo-requirements/docs/Issues_Seed_FoodGo.md`.
- Workflow `check-traceability.yml` kiểm tra UC thiếu `FEAT ID:` hàng tuần.

### Bài 2: *(Bỏ qua theo yêu cầu "chỉ github kh dùng jira")*

### Bài 3: CI/CD + AI Pipeline cho RM
- **(a) Sơ đồ luồng Pipeline:**
```mermaid
flowchart LR
    A["Dev commit code (#issue)"] --> B["GitHub Actions: Chạy Test"]
    B -->|Pass| C["Cập nhật status + Comment 'Build passed'"]
    B -->|Fail| D["Tạo Bug Issue + Label bug + Assign tác giả"]
    E["Issue mới được tạo"] --> F["LLM API / Python Classifier"]
    F --> G["Gợi ý Type + Priority + Assignee"]
```
- **(b) & (c) Implementation:** Đã viết workflow hoàn chỉnh tại `foodgo-requirements/.github/workflows/ci-ai-rm-pipeline.yml` và script Python `foodgo-requirements/scripts/simulate_ai_pipeline.py`.
- **(d) Kết quả chạy Demo trên 3 issue mẫu (`python .\foodgo-requirements\scripts\simulate_ai_pipeline.py --mode demo`):**
  - Issue #101 (`[UC] Khách hàng hủy đơn hàng...`) → `{"type": "use-case", "priority": "P1-High", "suggested_assignee": "ba-member-1"}`
  - Issue #102 (`[BUG] Crash ứng dụng khi thanh toán...`) → `{"type": "bug", "priority": "P0-Critical", "suggested_assignee": "dev-oncall"}`
  - Issue #103 (`[SUPL] Đảm bảo thời gian phản hồi...`) → `{"type": "non-functional", "priority": "P1-High", "suggested_assignee": "tech-lead"}`

### Bài 4: Phản biện và Tự đánh giá (Cá nhân)

#### a) Phản biện quan điểm của CTO (~300 từ)
Quan điểm "chỉ cần code chạy, quy trình và công cụ quản lý chỉ là nice-to-have" chỉ đúng khi công ty có 3–5 người và dưới 30 yêu cầu. Ở quy mô **30 người**, việc bỏ qua quy trình RM sẽ nhanh chóng tạo ra chi phí ẩn lớn hơn rất nhiều so với chi phí công cụ:
1. **Lãng phí do làm sai/làm lại:** Khi không có chuẩn Acceptance Criteria và vòng đời trạng thái rõ ràng (`In Analysis → Specified → In Development`), developer dễ code theo suy đoán. Một bug yêu cầu ở giai đoạn production tốn chi phí sửa gấp nhiều lần so với phát hiện ở bước review đặc tả.
2. **Đứt gãy traceability và kiểm soát thay đổi:** Với 30 người, hàng chục thay đổi mỗi tuần không qua Change Control sẽ khiến QA không biết test theo phiên bản nào, còn PM không biết tính năng nào đang bị chặn.
3. **Nếu không muốn chi tiền cho Jira, vẫn không được bỏ quy trình:** Có thể giữ **GitHub Issues & Projects** (miễn phí) nhưng **bắt buộc** chuẩn hóa bằng Issue Templates, bộ Labels phân tầng, GitHub Actions tự động hóa và Kanban board phân tách rõ bước phân tích với bước lập trình. Công cụ có thể miễn phí, nhưng quy trình RM là "must-have" để 30 người đi cùng một hướng.

#### b) Bảng tự đánh giá kỹ năng Chương 5 (Bảng 5.10)
| Kỹ năng | Mức độ (1–5) | Kế hoạch cải thiện |
|---|---|---|
| Phân biệt 7 hoạt động RM (Versioning, Baselining, Change Control...) | 4 | Ôn lại quy trình Change Control với CCB ở Chương 8 |
| So sánh công cụ RM theo tiêu chí (GitHub, Jira, Trello, Azure DevOps...) | 4 | Thực hành thêm bảng đánh giá TCO cho doanh nghiệp vừa |
| Thiết lập hệ thống RM trên GitHub (Templates, Labels, Projects, Actions) | 5 | Đã thành thạo qua 2 repo TMS & FoodGo |
| Thiết lập hệ thống RM trên Jira (Custom Fields, Workflow, JQL, Dashboard) | 2 | *(Không dùng trong bài này)* — sẽ thực hành thêm trên Jira Free nếu dự án sau yêu cầu |
| Viết JQL queries để tìm kiếm và phát hiện GAP | 2 | *(Không dùng trong bài này)* — đã thay thế thành thạo bằng `gh issue list --jq` |
| Thiết lập traceability `NEED → FEAT → UC → SUPL` trong công cụ | 5 | Duy trì chuẩn Task List + `check-traceability.yml` |
| Tạo Dashboard và báo cáo tự động cho stakeholder | 4 | Bổ sung GitHub Projects Chart View cho báo cáo tuần |
| Tự động hóa RM với CI/CD pipeline (GitHub Actions) | 5 | Đã viết & chạy thử workflow + Python script |
| Dùng AI features trong công cụ RM (Copilot, LLM API) | 4 | Thử nghiệm thêm với `ANTHROPIC_API_KEY` thực tế |
| Prompt engineering cho RM (sinh AC, tóm tắt discussion, phân loại issue) | 5 | Tiếp tục chuẩn hóa bộ prompt RICE cho từng loại yêu cầu |
