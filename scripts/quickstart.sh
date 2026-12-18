#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="174"
SKILL_SLUG="mkt-customer-survey-voc-mining"
REPO_URL="https://github.com/vbc-official/mkt-customer-survey-voc-mining.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Mục tiêu khai thác VoC" "Tìm lý do mua/từ chối mua, tìm ý tưởng bài viết mới, hay đo mức độ hài lòng (NPS/CSAT)."
  printf '  - %s: %s\n' "Nguồn dữ liệu sẵn có" "File xuất tin nhắn CSKH, đánh giá trên sàn/Google Maps, bình luận bài viết, hoặc kết quả khảo sát gần đây."
  printf '  - %s: %s\n' "Kênh phát khảo sát (nếu làm mới)" "Link Google Form/Typeform gửi qua Zalo, Email hoặc khảo sát nhanh 1-2 câu ngay sau thanh toán."
  printf '  - %s: %s\n' "Nhóm khách hàng cần ưu tiên" "Khách mới mua lần đầu, khách VIP mua lại nhiều lần hay khách từng hỏi tư vấn nhưng chưa mua."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ câu hỏi khảo sát VoC chuẩn 5-7 câu (kèm lời mời tham gia khảo sát)."
  printf '%s\n' "2. [ ] Bảng tổng hợp & Mã hóa Insight theo 4 nhóm (Động lực - Rào cản - Kết quả - Điểm nghẽn)."
  printf '%s\n' "3. [ ] Kho 10+ cụm từ đắt giá nguyên bản của khách hàng kèm gợi ý chuyển thành Ad Hook / Headline / Chủ đề bài viết."
  printf '%s\n' "4. [ ] Checklist ẩn danh dữ liệu và quy trình cập nhật kho VoC hàng quý."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thiết kế Bảng hỏi Khảo sát Ngắn gọn, Không dẫn dắt (Unbiased)"
  printf '   - %s\n' "Giới hạn bảng khảo sát trực tuyến ở mức 5-7 câu (hoàn thành trong <= 2 phút) để đạt tỷ lệ trả lời cao."
  printf '   - %s\n' "Kết hợp câu hỏi định lượng (NPS 0-10) với 3 câu hỏi mở vàng (Jobs-to-be-Done): 'Điều gì khiến bạn tìm đến giải pháp này?', 'Bạn đã từng lo ngại điều gì nhất trước khi mua?', 'Bạn mô tả lợi ích lớn nhất nhận được là gì?'."
  printf '%s\n' "2. Thu thập và Ẩn danh dữ liệu đa nguồn (VoC Data Collection)"
  printf '   - %s\n' "Gom mẫu dữ liệu từ 3 nguồn: Khảo sát trực tiếp + Đánh giá công khai (tích cực lẫn tiêu cực) + Nhật ký câu hỏi thường gặp ở bộ phận Sales/CSKH."
  printf '   - %s\n' "Loại bỏ tên thật, SĐT, email cá nhân trước khi đưa vào bảng phân tích để bảo mật dữ liệu."
  printf '%s\n' "3. Mã hóa Chủ đề (Thematic Tagging) và Trích xuất Ngôn ngữ gốc"
  printf '   - %s\n' "Phân loại từng câu trả lời vào 4 nhóm thẻ: (1) Nỗi đau & Động lực kích hoạt (Triggers), (2) Rào cản & Nỗi sợ (Objections), (3) Kết quả mong muốn (Outcomes), (4) Điểm chưa hài lòng (Friction)."
  printf '   - %s\n' "Lưu giữ nguyên văn những cụm từ đắt giá mà chính khách hàng tự nói ra (Sticky Phrases) thay vì tự ý biên tập sang ngôn ngữ chuyên môn."
  printf '%s\n' "4. Chuyển hóa Insight thành Tài sản Nội dung và Sản phẩm"
  printf '   - %s\n' "Dùng cụm từ gốc của khách hàng làm Tiêu đề quảng cáo (Ad Hooks) và Headline Landing Page."
  printf '   - %s\n' "Biến nhóm 'Rào cản & Nỗi sợ' thành bộ FAQ, bài viết giải đáp hoặc video xử lý từ chối."
  printf '%s\n' "5. Tổng hợp Báo cáo VoC và Đề xuất Hành động"
  printf '   - %s\n' "Xếp hạng Top 5 vấn đề/mong muốn xuất hiện với tần suất cao nhất và đề xuất hành động cụ thể cho Marketing, Sales và Sản phẩm."
  printf '   - %s\n' "Thiết lập lịch cập nhật kho dữ liệu VoC định kỳ hàng quý để theo dõi sự thay đổi trong tâm lý và ngôn ngữ khách hàng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc Vàng VoC Copywriting: Khách hàng tin ngôn ngữ của chính họ gấp nhiều lần ngôn ngữ bóng bẩy của người làm marketing; hãy dùng lại chính từ ngữ khách đã viết."
  printf '  * %s\n' "Quy tắc 2 Phút Khảo sát: Mỗi câu hỏi thêm vào làm giảm tỷ lệ hoàn thành; ưu tiên hỏi ít nhưng đúng trọng tâm và có quà nhỏ (voucher/tài liệu) cảm ơn."
  printf '  * %s\n' "Quy tắc Không hỏi dẫn dắt: Tránh hỏi 'Bạn có thấy sản phẩm A rất tuyệt vời không?'; hãy hỏi 'Trải nghiệm của bạn với sản phẩm A như thế nào?'."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
