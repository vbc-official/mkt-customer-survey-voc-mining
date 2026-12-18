# Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-customer-survey-voc-mining` | **Giấy phép:** MIT

Thiết kế bảng hỏi khảo sát Tiếng nói khách hàng (Voice of Customer - VoC), thu thập và phân tích dữ liệu định tính từ đánh giá, tin nhắn CSKH, bình luận để trích xuất đúng ngôn ngữ tự nhiên của khách hàng phục vụ viết bài bán hàng, SEO và cải tiến sản phẩm.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Đội ngũ nội dung bị cạn ý tưởng hoặc viết bài theo cảm tính chủ quan mà không biết khách hàng thực sự quan tâm điều gì.
- Tỷ lệ chuyển đổi trang đích/quảng cáo thấp dù sản phẩm tốt, nghi ngờ thông điệp chưa chạm đúng nỗi đau thật.
- Doanh nghiệp có hàng trăm tin nhắn inbox, cuộc gọi CSKH, đánh giá sản phẩm nhưng chưa bao giờ hệ thống hóa thành kho Insight.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-customer-survey-voc-mining` để thực hiện: Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Bảo vệ dữ liệu cá nhân (ẩn danh hóa thông tin khách hàng khi tổng hợp báo cáo VoC nội bộ và chỉ dùng dữ liệu khảo sát đúng mục đích đã thông báo).
- Phương pháp nghiên cứu định tính VoC Mining (Jobs-to-be-Done, Mã hóa chủ đề - Thematic Coding).
- Hệ thống đo lường trải nghiệm khách hàng chuẩn quốc tế: NPS (Net Promoter Score), CSAT (Customer Satisfaction) và CES (Customer Effort Score).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mục tiêu khai thác VoC** | Tìm lý do mua/từ chối mua, tìm ý tưởng bài viết mới, hay đo mức độ hài lòng (NPS/CSAT). |
| **Nguồn dữ liệu sẵn có** | File xuất tin nhắn CSKH, đánh giá trên sàn/Google Maps, bình luận bài viết, hoặc kết quả khảo sát gần đây. |
| **Kênh phát khảo sát (nếu làm mới)** | Link Google Form/Typeform gửi qua Zalo, Email hoặc khảo sát nhanh 1-2 câu ngay sau thanh toán. |
| **Nhóm khách hàng cần ưu tiên** | Khách mới mua lần đầu, khách VIP mua lại nhiều lần hay khách từng hỏi tư vấn nhưng chưa mua. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Mục tiêu khai thác VoC": "<Tìm lý do mua/từ chối mua, tìm ý tưởng bài viết >",
  "Nguồn dữ liệu sẵn có": "<File xuất tin nhắn CSKH, đánh giá trên sàn/Googl>",
  "Kênh phát khảo sát (nếu làm mới)": "<Link Google Form/Typeform gửi qua Zalo, Email ho>",
  "Nhóm khách hàng cần ưu tiên": "<Khách mới mua lần đầu, khách VIP mua lại nhiều l>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thiết kế Bảng hỏi Khảo sát Ngắn gọn, Không dẫn dắt (Unbiased)
  - Giới hạn bảng khảo sát trực tuyến ở mức 5-7 câu (hoàn thành trong <= 2 phút) để đạt tỷ lệ trả lời cao.
  - Kết hợp câu hỏi định lượng (NPS 0-10) với 3 câu hỏi mở vàng (Jobs-to-be-Done): 'Điều gì khiến bạn tìm đến giải pháp này?', 'Bạn đã từng lo ngại điều gì nhất trước khi mua?', 'Bạn mô tả lợi ích lớn nhất nhận được là gì?'.

### Bước 2: Thu thập và Ẩn danh dữ liệu đa nguồn (VoC Data Collection)
  - Gom mẫu dữ liệu từ 3 nguồn: Khảo sát trực tiếp + Đánh giá công khai (tích cực lẫn tiêu cực) + Nhật ký câu hỏi thường gặp ở bộ phận Sales/CSKH.
  - Loại bỏ tên thật, SĐT, email cá nhân trước khi đưa vào bảng phân tích để bảo mật dữ liệu.

### Bước 3: Mã hóa Chủ đề (Thematic Tagging) và Trích xuất Ngôn ngữ gốc
  - Phân loại từng câu trả lời vào 4 nhóm thẻ: (1) Nỗi đau & Động lực kích hoạt (Triggers), (2) Rào cản & Nỗi sợ (Objections), (3) Kết quả mong muốn (Outcomes), (4) Điểm chưa hài lòng (Friction).
  - Lưu giữ nguyên văn những cụm từ đắt giá mà chính khách hàng tự nói ra (Sticky Phrases) thay vì tự ý biên tập sang ngôn ngữ chuyên môn.

### Bước 4: Chuyển hóa Insight thành Tài sản Nội dung và Sản phẩm
  - Dùng cụm từ gốc của khách hàng làm Tiêu đề quảng cáo (Ad Hooks) và Headline Landing Page.
  - Biến nhóm 'Rào cản & Nỗi sợ' thành bộ FAQ, bài viết giải đáp hoặc video xử lý từ chối.

### Bước 5: Tổng hợp Báo cáo VoC và Đề xuất Hành động
  - Xếp hạng Top 5 vấn đề/mong muốn xuất hiện với tần suất cao nhất và đề xuất hành động cụ thể cho Marketing, Sales và Sản phẩm.
  - Thiết lập lịch cập nhật kho dữ liệu VoC định kỳ hàng quý để theo dõi sự thay đổi trong tâm lý và ngôn ngữ khách hàng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Vàng VoC Copywriting: Khách hàng tin ngôn ngữ của chính họ gấp nhiều lần ngôn ngữ bóng bẩy của người làm marketing; hãy dùng lại chính từ ngữ khách đã viết.
- Quy tắc 2 Phút Khảo sát: Mỗi câu hỏi thêm vào làm giảm tỷ lệ hoàn thành; ưu tiên hỏi ít nhưng đúng trọng tâm và có quà nhỏ (voucher/tài liệu) cảm ơn.
- Quy tắc Không hỏi dẫn dắt: Tránh hỏi 'Bạn có thấy sản phẩm A rất tuyệt vời không?'; hãy hỏi 'Trải nghiệm của bạn với sản phẩm A như thế nào?'.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Làm bảng khảo sát dài 20-30 câu khiến người dùng bỏ dở giữa chừng hoặc chọn bừa cho xong.
- [!] Chỉ đọc các lời khen 5 sao mà bỏ qua dữ liệu cực kỳ giá trị từ những người suýt mua nhưng từ chối, hoặc khách đánh giá 2-3 sao.
- [!] Thu thập xong để file nằm im trong thư mục mà không chuyển giao thành tiêu đề bài viết hay cải tiến trang bán hàng.

### Checklist đầu ra bắt buộc
- [ ] Bộ câu hỏi khảo sát VoC chuẩn 5-7 câu (kèm lời mời tham gia khảo sát).
- [ ] Bảng tổng hợp & Mã hóa Insight theo 4 nhóm (Động lực - Rào cản - Kết quả - Điểm nghẽn).
- [ ] Kho 10+ cụm từ đắt giá nguyên bản của khách hàng kèm gợi ý chuyển thành Ad Hook / Headline / Chủ đề bài viết.
- [ ] Checklist ẩn danh dữ liệu và quy trình cập nhật kho VoC hàng quý.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-customer-survey-voc-mining.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-customer-survey-voc-mining` (Windows) hoặc `~/.gemini/config/plugins/mkt-customer-survey-voc-mining` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-customer-survey-voc-mining/` vào `.agents/skills/mkt-customer-survey-voc-mining` hoặc `.claude/skills/mkt-customer-survey-voc-mining`.

### Cấu trúc tệp trong Repository
```text
mkt-customer-survey-voc-mining/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-customer-survey-voc-mining/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
