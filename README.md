# TMS - Hệ thống Quản lý Đào tạo (ICTU)

## Thông tin dự án
- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)
- **Thời gian:** 12 tháng
- **Team:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning + Agile/Scrum)
- **Công cụ RM:** GitHub Issues & Projects + GitHub Actions

## Cấu trúc quản lý yêu cầu

### Phân cấp yêu cầu
- **NEED** → Milestone + Epic issue (`feature` + `NEED-xx`)
- **FEAT** → Label `feature` + Epic issue (chứa Task List các UC con)
- **UC** → Issue với label `use-case`
- **SUPL** → Issue với label `non-functional` + label `FURPS-*`
- **CR** → Issue với label `change-request`

### Trạng thái yêu cầu (GitHub Projects Kanban — 6 cột)
| Cột Projects | Ý nghĩa |
|---|---|
| Backlog | Chưa được ưu tiên cho sprint/phase hiện tại |
| In Analysis | BA đang phân tích, làm rõ, viết acceptance criteria |
| Specified | Đã có acceptance criteria, sẵn sàng cho developer (Ready for Dev) |
| In Development | Developer đang code (có branch/PR liên kết) |
| In Review | QA đang test; PR đang được review |
| Done | Đã hoàn thành, đã merge và verify |

### Traceability
- Mỗi Epic FEAT chứa **Task List** (`- [ ] #...`) liên kết đến các UC con.
- Mỗi UC issue ghi rõ `FEAT ID` và mention Epic FEAT cha.
- Mỗi SUPL issue liên kết đến các UC và FEAT liên quan.
- Mỗi PR (Pull Request) phải mention ít nhất 1 issue (ví dụ: `Closes #12`).

### Liên kết nhanh
- [Kanban Board](https://github.com/dtc245180013-droid/tms-requirements/projects/1)
- [Issue Templates](https://github.com/dtc245180013-droid/tms-requirements/issues/new/choose)
- [Traceability Matrix](docs/Traceability_Matrix.md)
- [Danh sách Issues mẫu (CS-5.2)](docs/Issues_Seed_TMS.md)
- [Bài làm Chương 5 (từ trang 13 — chỉ GitHub)](docs/BAI_LAM_CHUONG_5_GITHUB.md)
