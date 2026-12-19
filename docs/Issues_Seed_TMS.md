# Bộ Issues mẫu cho Dự án TMS (Case Study CS-5.2)

Gồm: **3 NEED**, **8 FEAT**, **10 UC**, **5 SUPL** (Tổng: 26 issues).

---

## 1. NEED (3 Epic Issues)
1. **[NEED-01] Tự động hóa đăng ký môn học** (`feature`, `NEED-01`, `P0-Critical`) — Milestone: `Phase 1 — MVP`
   - Mục tiêu: Giảm thời gian xử lý đăng ký môn học từ 5 ngày xuống < 1 ngày; giảm tỉ lệ sai sót từ 3% xuống < 0.1%.
2. **[NEED-02] Minh bạch thông tin đào tạo** (`feature`, `NEED-02`, `P1-High`) — Milestone: `Phase 2 — Enhanced`
   - Mục tiêu: Sinh viên, giảng viên và phụ huynh tra cứu chương trình đào tạo, lịch sử học tập và kết quả trực tuyến theo thời gian thực.
3. **[NEED-03] Cảnh báo học vụ sớm** (`feature`, `NEED-03`, `P2-Medium`) — Milestone: `Phase 3 — Advanced`
   - Mục tiêu: Tự động phát hiện sinh viên có nguy cơ tụt GPA/thiếu tín chỉ để cố vấn học tập can thiệp kịp thời.

---

## 2. FEAT (8 Feature Issues)
1. **[FEAT-01] Đăng ký môn học trực tuyến** (`feature`, `NEED-01`, `P0-Critical`, `ready-for-dev`) — Phase 1
   - Task List: `- [ ] #12 UC-DK-01`, `- [ ] #13 UC-DK-02`, `- [ ] #14 UC-DK-03`
2. **[FEAT-02] Xếp thời khóa biểu tự động** (`feature`, `NEED-01`, `P1-High`, `needs-analysis`) — Phase 1
   - Task List: `- [ ] #15 UC-TKB-01`, `- [ ] #16 UC-TKB-02`
3. **[FEAT-04] Quản lý danh mục môn học** (`feature`, `NEED-01`, `P0-Critical`, `ready-for-dev`) — Phase 1
   - Task List: `- [x] #18 UC-MH-01`
4. **[FEAT-00] Đăng nhập & Xác thực** (`feature`, `NEED-01`, `P0-Critical`, `ready-for-dev`) — Phase 1
   - Task List: `- [x] #17 UC-AUTH-01`
5. **[FEAT-03] Tra cứu chương trình đào tạo (CTDT)** (`feature`, `NEED-02`, `P1-High`, `needs-analysis`) — Phase 2
   - Task List: `- [ ] #19 UC-CTDT-01`
6. **[FEAT-06] Dashboard kết quả học tập** (`feature`, `NEED-02`, `P2-Medium`, `needs-analysis`) — Phase 2
   - Task List: `- [ ] #20 UC-DASH-01`
7. **[FEAT-05] Hệ thống cảnh báo học vụ sớm** (`feature`, `NEED-03`, `P2-Medium`, `needs-analysis`) — Phase 3
   - Task List: `- [ ] #21 UC-CB-01`
8. **[FEAT-07] Báo cáo phân tích & Gợi ý AI** (`feature`, `NEED-03`, `P3-Low`, `needs-analysis`) — Phase 3

---

## 3. UC (10 Use Case Issues)
1. **[UC-DK-01] Sinh viên đăng ký môn học** (`use-case`, `NEED-01`, `P0-Critical`, `in-progress`) — FEAT ID: `FEAT-01`
2. **[UC-DK-02] Sinh viên hủy đăng ký môn học** (`use-case`, `NEED-01`, `P0-Critical`, `ready-for-dev`) — FEAT ID: `FEAT-01`
3. **[UC-DK-03] Sinh viên xem lịch sử đăng ký** (`use-case`, `NEED-01`, `P2-Medium`, `in-progress`) — FEAT ID: `FEAT-01`
4. **[UC-TKB-01] Phòng Đào tạo xếp TKB tự động** (`use-case`, `NEED-01`, `P1-High`, `needs-analysis`) — FEAT ID: `FEAT-02`
5. **[UC-TKB-02] Sinh viên xem TKB cá nhân theo tuần** (`use-case`, `NEED-01`, `P1-High`, `ready-for-dev`) — FEAT ID: `FEAT-02`
6. **[UC-AUTH-01] Đăng nhập SSO tài khoản ICTU** (`use-case`, `NEED-01`, `P0-Critical`, `ready-for-dev`) — FEAT ID: `FEAT-00`
7. **[UC-MH-01] Phòng Đào tạo quản lý lớp học phần** (`use-case`, `NEED-01`, `P0-Critical`, `ready-for-dev`) — FEAT ID: `FEAT-04`
8. **[UC-CTDT-01] Sinh viên tra cứu CTDT và môn tiên quyết** (`use-case`, `NEED-02`, `P1-High`, `needs-analysis`) — FEAT ID: `FEAT-03`
9. **[UC-DASH-01] Sinh viên xem Dashboard GPA & tín chỉ** (`use-case`, `NEED-02`, `P2-Medium`, `needs-analysis`) — FEAT ID: `FEAT-06`
10. **[UC-CB-01] Cố vấn học tập nhận cảnh báo sinh viên nguy cơ** (`use-case`, `NEED-03`, `P2-Medium`, `needs-analysis`) — FEAT ID: `FEAT-05`

---

## 4. SUPL (5 Non-functional Issues)
1. **[SUPL-P-01] Hiệu năng đăng ký môn giờ cao điểm** (`non-functional`, `FURPS-P`, `NEED-01`, `P0-Critical`) — Liên kết: `FEAT-01`, `FEAT-02`, `UC-DK-01`, `UC-TKB-01`
   - Phản hồi `<= 2s` với tối đa `5.000 CCU`, percentile 95 `<= 3s`.
2. **[SUPL-S-01] Bảo mật xác thực & phân quyền** (`non-functional`, `FURPS-S`, `NEED-01`, `P0-Critical`) — Liên kết: `FEAT-00`, `UC-AUTH-01`
   - Hỗ trợ HTTPS/TLS 1.3, JWT hết hạn sau 30 phút không hoạt động, phân quyền RBAC.
3. **[SUPL-U-01] Giao diện Mobile-first cho đăng ký môn** (`non-functional`, `FURPS-U`, `NEED-01`, `P1-High`) — Liên kết: `FEAT-01`, `UC-DK-01`
   - Responsive trên màn hình >= 360px, hoàn thành đăng ký trong <= 3 bước chạm.
4. **[SUPL-R-01] Độ sẵn sàng 99.9% trong tuần đăng ký** (`non-functional`, `FURPS-R`, `NEED-01`, `P0-Critical`) — Liên kết: `FEAT-01`, `FEAT-02`, `UC-DK-01`, `UC-TKB-01`
   - Zero-downtime deployment, backup tự động mỗi 1 giờ trong tuần cao điểm.
5. **[SUPL-M-01] Khả năng bảo trì & mở rộng module CTDT** (`non-functional`, `FURPS-S`, `NEED-02`, `P2-Medium`) — Liên kết: `FEAT-03`, `UC-CTDT-01`
   - Code coverage >= 80%, tài liệu OpenAPI 3.0 cho toàn bộ endpoint tra cứu.
