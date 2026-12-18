# Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-specialty-agri-ecommerce-story` | **Giấy phép:** MIT

Hướng dẫn xây dựng câu chuyện thương hiệu nông sản bản địa chạm cảm xúc, tối ưu gian hàng Shopee/TikTok Shop/OCOP Mall, đóng gói chống va đập cho nông sản tươi/chế biến, kiểm soát tỷ lệ hoàn hàng và tuân thủ quy định pháp lý bán thực phẩm trên sàn TMĐT.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Hợp tác xã, cơ sở OCOP hoặc trang trại muốn chuyển dịch từ bán buôn qua thương lái sang bán trực tiếp (D2C) đặc sản vùng miền trên Shopee, TikTok Shop, Lazada.
- Cần xây dựng tuyến nội dung kể chuyện nông trại (Farm-to-Table Storytelling) để tạo niềm tin và thoát khỏi cuộc chiến phá giá trên sàn.
- Gặp vấn đề tỷ lệ hư hỏng, dập nát hoặc hoàn hàng (bom hàng) cao khi vận chuyển nông sản tươi/đặc sản đi tỉnh.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-specialty-agri-ecommerce-story` để thực hiện: Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị định 52/2013/NĐ-CP và Nghị định 85/2021/NĐ-CP về Thương mại điện tử (nghĩa vụ cung cấp thông tin hàng hóa, nguồn gốc xuất xứ của người bán trên sàn).
- Luật An toàn thực phẩm 2010 và Nghị định 15/2018/NĐ-CP (yêu cầu Bản tự công bố sản phẩm, Giấy chứng nhận cơ sở đủ điều kiện ATTP khi mở gian hàng thực phẩm chính hãng Mall trên sàn TMĐT).
- Luật Bảo vệ quyền lợi người tiêu dùng 2023 và quy định về ghi nhãn hàng hóa (Nghị định 43/2017/NĐ-CP, 111/2021/NĐ-CP).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin đặc sản & USP** | Tên sản phẩm (tươi hay chế biến khô/đóng lọ), vùng trồng, chứng nhận (OCOP, VietGAP, Hữu cơ), giá bán lẻ mục tiêu và biên lợi nhuận gộp. |
| **Hồ sơ pháp lý gian hàng** | Giấy ĐKKD/HTX, Giấy chứng nhận ATTP, Bản tự công bố sản phẩm và giấy đăng ký nhãn hiệu (nếu vào Shopee Mall/TikTok Shop Mall). |
| **Năng lực đóng gói & vận chuyển** | Hạn sử dụng (Shelf-life), điều kiện bảo quản (nhiệt độ thường hay cần lạnh), quy cách đóng gói chống sốc hiện tại. |
| **Tài nguyên nội dung** | Hình ảnh/video thực tế tại vườn, quy trình thu hoạch, chế biến thủ công và gương mặt người nông dân/chủ thể. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin đặc sản & USP": "<Tên sản phẩm (tươi hay chế biến khô/đóng lọ), vù>",
  "Hồ sơ pháp lý gian hàng": "<Giấy ĐKKD/HTX, Giấy chứng nhận ATTP, Bản tự công>",
  "Năng lực đóng gói & vận chuyển": "<Hạn sử dụng (Shelf-life), điều kiện bảo quản (nh>",
  "Tài nguyên nội dung": "<Hình ảnh/video thực tế tại vườn, quy trình thu h>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Hoàn thiện điều kiện pháp lý mở gian hàng thực phẩm trên sàn TMĐT
  - Chuẩn bị đầy đủ Giấy chứng nhận cơ sở đủ điều kiện ATTP (hoặc cam kết ATTP theo quy định nếu thuộc diện miễn) và Bản tự công bố sản phẩm để đăng tải khi sàn kiểm duyệt ngành hàng Thực phẩm & Đồ uống.
  - Thiết kế bao bì và nhãn phụ có đầy đủ ngày sản xuất, hạn sử dụng, thành phần, hướng dẫn bảo quản và thông tin chịu trách nhiệm sản phẩm.

### Bước 2: Xây dựng Câu chuyện thương hiệu bản địa (Brand Storytelling) và Bộ ảnh chuẩn sàn
  - Khai thác 3 trụ cột câu chuyện thật: Nguồn gốc thổ nhưỡng ('Từ vùng đất...'), Quy trình tử tế ('Thu hái đúng độ chín, không chất bảo quản...'), và Giá trị cộng đồng ('Mỗi đơn hàng đồng hành cùng X hộ nông dân').
  - Sản xuất bộ ảnh sản phẩm rõ nét kèm ảnh chứng nhận (OCOP/VietGAP/Test kiểm nghiệm) và video ngắn 15-45 giây quay trực tiếp tại vườn/xưởng để chạy TikTok Shop và livestream tại vườn.

### Bước 3: Thiết kế cấu trúc giá sàn TMĐT (Pricing) và Combo tăng giá trị đơn (AOV)
  - Tính giá bán trên sàn đã bao gồm đầy đủ: Phí sàn + Phí thanh toán + Phí Freeship Xtra + Thuế GTGT/TNCN/TNDN + Chi phí hộp carton/chống sốc + Dự phòng tỷ lệ hoàn hàng (2-5%).
  - Tạo các Combo dùng thử, Combo quà tặng đặc sản hoặc phân loại trọng lượng (250g, 500g, 1kg) để tối ưu phí vận chuyển và tăng giá trị đơn hàng trung bình.

### Bước 4: Chuẩn hóa quy trình đóng gói chống sốc và kiểm soát nông sản tươi đi tỉnh
  - Đối với nông sản tươi (trái cây): chỉ bán online các loại chịu va đập khá (cam, bưởi, ổi, bơ xanh, xoài ương), bọc xốp lưới từng quả, dùng thùng carton 5 lớp có lỗ thoáng và bật kênh vận chuyển Hỏa tốc/Nhanh.
  - Đối với đặc sản chế biến/lọ thủy tinh: quấn xốp nổ tối thiểu 3 lớp, chèn vách ngăn carton và dán tem 'Hàng dễ vỡ - Thực phẩm xử lý ngay'.

### Bước 5: Vận hành CSKH, xử lý khiếu nại và mở rộng tệp khách hàng trung thành
  - Thiết lập chính sách '1 đổi 1 hoặc hoàn tiền ngay trong 24h nếu hàng hư hỏng do vận chuyển' (kèm ảnh/video mở hộp) để nhận đánh giá 5 sao thay vì tranh cãi với khách.
  - Đính kèm thiệp cảm ơn có mã QR kể chuyện vùng trồng và hướng dẫn bảo quản/chế biến món ngon vào mỗi kiện hàng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Công thức tính giá bán sàn TMĐT không bị lỗ: `Giá bán sàn = (Giá vốn + Chi phí đóng gói + Lợi nhuận mục tiêu) / (1 - % Phí sàn - % Phí thanh toán - % Phí Freeship/Voucher - % Thuế - % Dự phòng hoàn hàng)`.
- Quy tắc 3 giây đầu video bán nông sản: Phải đưa hình ảnh thật tại vườn/thu hoạch/cắt thử sản phẩm chín mọng lên ngay 3 giây đầu tiên trước khi giới thiệu giá.
- Ngưỡng an toàn vận chuyển nông sản tươi đường bộ: Thời gian giao hàng của đơn vị vận chuyển phải nhỏ hơn 50% thời gian chín/hư hỏng tự nhiên của sản phẩm ở nhiệt độ thường.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Tính giá bán trên sàn bằng cách lấy giá bán tại vườn cộng thêm vài nghìn đồng, quên trừ 15-22% tổng các loại phí sàn, thuế và chi phí hộp xốp nên càng bán càng lỗ.
- [!] Bán trái cây đã chín mềm qua giao hàng tiêu chuẩn mất 3-5 ngày khiến hàng tới tay khách bị thối nhũn, nhận bão đánh giá 1 sao và bị khóa gian hàng.
- [!] Quảng cáo công dụng đặc sản (như mật ong, tinh bột nghệ, trà thảo mộc) bằng các từ ngữ 'chữa bách bệnh', 'trị tiểu đường' vi phạm chính sách sàn và luật quảng cáo.

### Checklist đầu ra bắt buộc
- [ ] Khung Câu chuyện thương hiệu nông sản bản địa và Kịch bản video ngắn quay tại vườn
- [ ] Bảng Excel tính giá bán trên sàn TMĐT (bao gồm phí sàn, thuế, đóng gói và dự phòng hoàn)
- [ ] Quy trình đóng gói chuẩn (SOP) cho nông sản tươi và đặc sản lọ thủy tinh/khô
- [ ] Checklist hồ sơ pháp lý ATTP cần thiết để mở gian hàng chính hãng trên Shopee/TikTok Shop

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-specialty-agri-ecommerce-story.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-specialty-agri-ecommerce-story` (Windows) hoặc `~/.gemini/config/plugins/agr-specialty-agri-ecommerce-story` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-specialty-agri-ecommerce-story/` vào `.agents/skills/agr-specialty-agri-ecommerce-story` hoặc `.claude/skills/agr-specialty-agri-ecommerce-story`.

### Cấu trúc tệp trong Repository
```text
agr-specialty-agri-ecommerce-story/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-specialty-agri-ecommerce-story/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
