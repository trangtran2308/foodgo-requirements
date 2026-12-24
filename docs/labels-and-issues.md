# Bộ 19 Labels & Danh sách đầy đủ 14 Issues cho FoodGo (Bài 1 & Bài 2 — mục 5.8)

**Tổng cộng: 14 Issues** (đáp ứng yêu cầu ≥ 12): **2 NEED Epic + 4 FEAT + 5 UC + 3 SUPL**. Tất cả đều điền đầy đủ các trường theo Issue Template tương ứng.

---

## 1. Bộ Labels (19 labels — lưu tại [`labels.json`](./labels.json))
| Nhóm | Labels |
|------|--------|
| Loại | `feature`, `use-case`, `non-functional`, `bug` |
| NEED | `NEED-01` (Đặt & thanh toán nhanh), `NEED-02` (Theo dõi giao hàng minh bạch) |
| Ưu tiên | `P0-Critical`, `P1-High`, `P2-Medium`, `P3-Low` |
| Trạng thái | `needs-analysis`, `ready-for-dev`, `in-progress`, `blocked` |
| FURPS+ | `FURPS-F`, `FURPS-U`, `FURPS-R`, `FURPS-P`, `FURPS-S` |

---

## 2. NEED Epic (2)

### #1 — `[FEAT] NEED-01: Tăng tốc trải nghiệm đặt món và thanh toán`
- **Labels:** `feature`, `NEED-01`, `P0-Critical`, `ready-for-dev`
- **Mô tả:** Giúp khách hàng hoàn tất chọn quán, đặt món và thanh toán trong dưới 60 giây với tỉ lệ thanh toán lỗi < 0.2%.
- **Stakeholder:** Khách hàng (primary), Nhà hàng (secondary)
- **Task List các FEAT con:**
  - [ ] #3 FEAT-01: Tìm kiếm & Giỏ hàng
  - [ ] #4 FEAT-02: Thanh toán trực tuyến
- **Acceptance Criteria:**
  - [ ] Thời gian trung bình từ mở app đến tạo đơn thành công ≤ 60 giây.
- **Kano:** Performance

### #2 — `[FEAT] NEED-02: Minh bạch hóa trạng thái giao hàng thời gian thực`
- **Labels:** `feature`, `NEED-02`, `P1-High`, `needs-analysis`
- **Mô tả:** Cho phép khách hàng theo dõi vị trí tài xế, thời gian giao dự kiến (ETA) và gửi đánh giá sau khi nhận món.
- **Stakeholder:** Khách hàng (primary), Tài xế & Bộ phận CSKH (secondary)
- **Task List các FEAT con:**
  - [ ] #5 FEAT-03: Theo dõi đơn hàng GPS
  - [ ] #6 FEAT-04: Thông báo & Đánh giá đơn hàng
- **Acceptance Criteria:**
  - [ ] Giảm ≥ 40% lượt gọi CSKH hỏi "đơn hàng đang ở đâu".
- **Kano:** Delighter

---

## 3. FEAT Issues (4)

### #3 — `[FEAT] FEAT-01: Tìm kiếm & Giỏ hàng`
- **Labels:** `feature`, `NEED-01`, `P0-Critical`, `in-progress` | **NEED ID:** `NEED-01`
- **Mô tả:** Tìm kiếm quán ăn/món ăn theo vị trí GPS, danh mục, mức giá và quản lý giỏ hàng (thêm/xóa/chỉnh topping/ghi chú).
- **Stakeholder:** Khách hàng, Nhà hàng
- **Task List các UC con:**
  - [ ] #7 UC-OD-01: Khách hàng tìm kiếm món ăn theo vị trí & bộ lọc
  - [ ] #8 UC-OD-02: Khách hàng thêm món vào giỏ và đặt đơn
- **Acceptance Criteria:**
  - [ ] Kết quả tìm kiếm trả về theo khoảng cách tăng dần kèm ETA dự kiến.
  - [ ] Giỏ hàng tính đúng tạm tính, phí giao hàng và mã giảm giá.
- **Kano:** Performance

### #4 — `[FEAT] FEAT-02: Thanh toán trực tuyến`
- **Labels:** `feature`, `NEED-01`, `P0-Critical`, `ready-for-dev` | **NEED ID:** `NEED-01`
- **Mô tả:** Hỗ trợ thanh toán qua ví điện tử (MoMo/ZaloPay), thẻ ngân hàng và tiền mặt khi nhận hàng (COD).
- **Stakeholder:** Khách hàng, Bộ phận Kế toán, Nhà hàng
- **Task List các UC con:**
  - [ ] #9 UC-PAY-01: Khách hàng thanh toán qua ví điện tử / COD
- **Acceptance Criteria:**
  - [ ] Tự động đối soát trạng thái giao dịch với cổng thanh toán trong ≤ 10 giây.
- **Kano:** Basic

### #5 — `[FEAT] FEAT-03: Theo dõi đơn hàng GPS`
- **Labels:** `feature`, `NEED-02`, `P1-High`, `needs-analysis` | **NEED ID:** `NEED-02`
- **Mô tả:** Hiển thị bản đồ trực tiếp vị trí tài xế, lộ trình giao hàng và ETA cập nhật định kỳ.
- **Stakeholder:** Khách hàng, Tài xế
- **Task List các UC con:**
  - [ ] #10 UC-TRK-01: Khách hàng xem vị trí tài xế theo thời gian thực
- **Acceptance Criteria:**
  - [ ] Vị trí tài xế làm mới mỗi 5–10 giây khi đơn ở trạng thái "Đang giao".
- **Kano:** Delighter

### #6 — `[FEAT] FEAT-04: Thông báo & Đánh giá đơn hàng`
- **Labels:** `feature`, `NEED-02`, `P2-Medium`, `needs-analysis` | **NEED ID:** `NEED-02`
- **Mô tả:** Gửi push notification ở mỗi bước chuyển trạng thái đơn và cho phép chấm sao, nhận xét quán ăn/tài xế.
- **Stakeholder:** Khách hàng, Nhà hàng, Tài xế
- **Task List các UC con:**
  - [ ] #11 UC-REV-01: Khách hàng đánh giá món ăn và tài xế sau giao hàng
- **Acceptance Criteria:**
  - [ ] Push notification gửi trong vòng 15 giây kể từ khi trạng thái đơn thay đổi.
- **Kano:** Performance

---

## 4. UC Issues (5)

### #7 — `[UC] UC-OD-01: Khách hàng tìm kiếm món ăn theo vị trí & bộ lọc`
- **Labels:** `use-case`, `NEED-01`, `P1-High`, `ready-for-dev` | **Board:** `Ready for Dev`
- **User Story:** **Là một** khách hàng, **tôi muốn** tìm quán ăn gần tôi và lọc theo loại món, giá, điểm đánh giá, **để** nhanh chóng chọn được bữa ăn phù hợp.
- **FEAT liên quan:** FEAT ID: `FEAT-01`
- **Acceptance Criteria:**
  - [ ] Hiển thị danh sách quán trong bán kính 5 km mặc định (tùy chỉnh được).
  - [ ] Cho phép lọc đồng thời theo danh mục món, mức giá và đánh giá ≥ 4 sao.
- **Main Flow:** (1) Mở thanh tìm kiếm → (2) Nhập từ khóa/chọn bộ lọc → (3) Xem danh sách quán kèm khoảng cách & ETA.
- **Exception Flows:** (1) Không tìm thấy kết quả: gợi ý từ khóa gần giống hoặc mở rộng bán kính; (2) Tắt GPS: yêu cầu nhập địa chỉ thủ công.

### #8 — `[UC] UC-OD-02: Khách hàng thêm món vào giỏ và đặt đơn`
- **Labels:** `use-case`, `NEED-01`, `P0-Critical`, `in-progress` | **Board:** `In Progress`
- **User Story:** **Là một** khách hàng, **tôi muốn** thêm món kèm tùy chọn size/topping vào giỏ và nhấn đặt đơn, **để** nhà hàng nhanh chóng tiếp nhận và chuẩn bị món.
- **FEAT liên quan:** FEAT ID: `FEAT-01`
- **Acceptance Criteria:**
  - [ ] Tự động tính lại tổng tiền khi đổi số lượng, topping hoặc áp mã giảm giá.
  - [ ] Chặn thêm món từ hai nhà hàng khác nhau (hỏi xác nhận làm mới giỏ).
- **Main Flow:** (1) Chọn món & tùy chọn → (2) Thêm vào giỏ → (3) Kiểm tra địa chỉ & tổng tiền → (4) Chuyển sang thanh toán.
- **Exception Flows:** (1) Quán vừa đóng cửa/hết món: báo ngay trước khi xác nhận đơn.

### #9 — `[UC] UC-PAY-01: Khách hàng thanh toán qua ví điện tử / COD`
- **Labels:** `use-case`, `NEED-01`, `P0-Critical`, `ready-for-dev` | **Board:** `Ready for Dev`
- **User Story:** **Là một** khách hàng, **tôi muốn** chọn thanh toán bằng ví điện tử hoặc COD, **để** hoàn tất đơn hàng thuận tiện và an toàn.
- **FEAT liên quan:** FEAT ID: `FEAT-02`
- **Acceptance Criteria:**
  - [ ] Không bao giờ trừ tiền 2 lần khi người dùng bấm thanh toán lặp lại (idempotent).
  - [ ] Tạo đơn thành công và gửi thông báo cho nhà hàng ngay sau khi xác nhận thanh toán.
- **Main Flow:** (1) Chọn phương thức thanh toán → (2) Xác nhận (hoặc chuyển sang app ví) → (3) Nhận webhook kết quả → (4) Hiển thị hóa đơn điện tử.
- **Exception Flows:** (1) Ví báo lỗi/hủy giao dịch: giữ nguyên giỏ hàng, cho phép đổi sang COD.

### #10 — `[UC] UC-TRK-01: Khách hàng xem vị trí tài xế theo thời gian thực`
- **Labels:** `use-case`, `NEED-02`, `P1-High`, `needs-analysis` | **Board:** `In Analysis`
- **User Story:** **Là một** khách hàng, **tôi muốn** theo dõi vị trí tài xế và ETA trực tiếp trên bản đồ, **để** chủ động ra nhận hàng đúng lúc.
- **FEAT liên quan:** FEAT ID: `FEAT-03`
- **Acceptance Criteria:**
  - [ ] Cập nhật tọa độ tài xế mỗi 5–10 giây khi đang giao.
  - [ ] Hiển thị các mốc trạng thái: Đã xác nhận → Đang chuẩn bị → Đang giao → Đã giao.
- **Main Flow:** (1) Mở đơn đang hoạt động → (2) Xem bản đồ trực tiếp & ETA → (3) Nút gọi/chat nhanh tài xế.
- **Exception Flows:** (1) Mất tín hiệu GPS tài xế > 60 giây: hiển thị tọa độ gần nhất kèm thời điểm cập nhật.

### #11 — `[UC] UC-REV-01: Khách hàng đánh giá món ăn và tài xế sau giao hàng`
- **Labels:** `use-case`, `NEED-02`, `P2-Medium`, `needs-analysis` | **Board:** `Backlog`
- **User Story:** **Là một** khách hàng, **tôi muốn** chấm điểm 1–5 sao và viết nhận xét cho quán và tài xế sau khi nhận món, **để** chia sẻ trải nghiệm và giúp cải thiện dịch vụ.
- **FEAT liên quan:** FEAT ID: `FEAT-04`
- **Acceptance Criteria:**
  - [ ] Chỉ mở quyền đánh giá sau khi đơn chuyển sang "Đã giao" (trong vòng 7 ngày).
  - [ ] Cho phép đính kèm tối đa 3 ảnh (≤ 5MB/ảnh).
- **Main Flow:** (1) Nhận thông báo mời đánh giá → (2) Chấm sao & viết nhận xét → (3) Nhấn Gửi → (4) Cập nhật điểm trung bình của quán.
- **Exception Flows:** (1) Quá 7 ngày: ẩn nút đánh giá.

---

## 5. SUPL Issues (3)

### #12 — `[SUPL] SUPL-P-01: Hiệu năng tìm kiếm quán ăn`
- **Labels:** `non-functional`, `FURPS-P`, `NEED-01`, `P1-High`
- **FEAT liên quan:** `FEAT-01` | **UC liên quan:** `UC-OD-01`
- **Mô tả:** API tìm kiếm quán ăn theo vị trí phản hồi ≤ 1.5 giây (p95) với 2.000 người dùng đồng thời vào giờ cao điểm trưa (11:30–12:30).
- **Acceptance Criteria:**
  - [ ] Kiểm thử tải k6/JMeter với 2.000 CCU đạt p95 ≤ 1.5s, tỉ lệ lỗi < 0.5%.

### #13 — `[SUPL] SUPL-R-01: An toàn giao dịch thanh toán (Idempotency)`
- **Labels:** `non-functional`, `FURPS-R`, `NEED-01`, `P0-Critical`
- **FEAT liên quan:** `FEAT-02` | **UC liên quan:** `UC-PAY-01`
- **Mô tả:** Mọi yêu cầu thanh toán phải sử dụng `idempotency-key` để ngăn trừ tiền trùng lặp khi người dùng rớt mạng hoặc bấm nút nhiều lần.
- **Acceptance Criteria:**
  - [ ] Kiểm thử gửi lặp 5 request cùng `idempotency-key` chỉ tạo đúng 1 giao dịch.

### #14 — `[SUPL] SUPL-U-01: Tiện dụng đặt lại món cũ trên di động`
- **Labels:** `non-functional`, `FURPS-U`, `NEED-01`, `P2-Medium`
- **FEAT liên quan:** `FEAT-01` | **UC liên quan:** `UC-OD-02`
- **Mô tả:** Khách hàng có thể đặt lại một đơn hàng gần đây trong ≤ 2 lần chạm từ màn hình chính trên điện thoại 6 inch.
- **Acceptance Criteria:**
  - [ ] Usability test với 5 người dùng: 100% hoàn tất thao tác "Đặt lại" trong ≤ 2 chạm.
