# FoodGo — Hệ thống Quản lý Yêu cầu (GitHub Issues & Projects)

## Thông tin dự án
- **Sản phẩm:** FoodGo — Ứng dụng đặt đồ ăn trực tuyến
- **Team:** 8 người (startup, Scrum 2 tuần/sprint, ngân sách hạn chế)
- **Công cụ RM:** GitHub Issues & Projects + GitHub Actions (+ AI classification)

## Cấu trúc quản lý yêu cầu

### Phân cấp yêu cầu
- **NEED** → Epic Issue với label `feature` + `NEED-XX`
- **FEAT** → Epic Issue với label `feature`
- **UC** → Issue với label `use-case`
- **SUPL** → Issue với label `non-functional` + `FURPS-*`
- **Bug** → Issue với label `bug`

### Kanban Board (5 cột)
| Cột | Ý nghĩa |
|-----|---------|
| Backlog | Chưa đưa vào sprint hiện tại |
| In Analysis | BA đang phân tích & viết Acceptance Criteria |
| Ready for Dev | Đã đặc tả đủ, sẵn sàng cho developer |
| In Progress | Developer đang code / review PR |
| Done | Đã merge & kiểm thử xong |

### Built-in Automation
1. **Auto-add to project:** Issue có label `use-case` tự động được thêm vào cột `Backlog`.
2. **Item closed → Move to Done:** Khi issue đóng, tự động chuyển sang cột `Done`.

### Workflows tự động (`.github/workflows/`)
- `check-traceability.yml`: Kiểm tra hàng tuần các UC chưa liên kết FEAT cha.
- `cicd-ai-rm-pipeline.yml`: Pipeline CI/CD + AI phân loại issue mới, cập nhật trạng thái khi test pass và tự tạo bug issue khi test fail.

### Liên kết nhanh
- [Kanban Board](https://github.com/users/trangtran2308/projects/2)
- [Issues](https://github.com/trangtran2308/foodgo-requirements/issues)
- [Actions CI/CD](https://github.com/trangtran2308/foodgo-requirements/actions)
