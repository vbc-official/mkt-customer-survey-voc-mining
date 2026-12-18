#!/usr/bin/env python3
"""Python runner and input validator for mkt-customer-survey-voc-mining."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "174",
  "slug": "mkt-customer-survey-voc-mining",
  "title": "Khảo sát tiếng nói khách hàng (VoC) và khai thác insight nội dung",
  "description": "Thiết kế bảng hỏi khảo sát Tiếng nói khách hàng (Voice of Customer - VoC), thu thập và phân tích dữ liệu định tính từ đánh giá, tin nhắn CSKH, bình luận để trích xuất đúng ngôn ngữ tự nhiên của khách hàng phục vụ viết bài bán hàng, SEO và cải tiến sản phẩm.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Mục tiêu khai thác VoC",
      "detail": "Tìm lý do mua/từ chối mua, tìm ý tưởng bài viết mới, hay đo mức độ hài lòng (NPS/CSAT)."
    },
    {
      "field": "Nguồn dữ liệu sẵn có",
      "detail": "File xuất tin nhắn CSKH, đánh giá trên sàn/Google Maps, bình luận bài viết, hoặc kết quả khảo sát gần đây."
    },
    {
      "field": "Kênh phát khảo sát (nếu làm mới)",
      "detail": "Link Google Form/Typeform gửi qua Zalo, Email hoặc khảo sát nhanh 1-2 câu ngay sau thanh toán."
    },
    {
      "field": "Nhóm khách hàng cần ưu tiên",
      "detail": "Khách mới mua lần đầu, khách VIP mua lại nhiều lần hay khách từng hỏi tư vấn nhưng chưa mua."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết kế Bảng hỏi Khảo sát Ngắn gọn, Không dẫn dắt (Unbiased)",
      "actions": [
        "Giới hạn bảng khảo sát trực tuyến ở mức 5-7 câu (hoàn thành trong <= 2 phút) để đạt tỷ lệ trả lời cao.",
        "Kết hợp câu hỏi định lượng (NPS 0-10) với 3 câu hỏi mở vàng (Jobs-to-be-Done): 'Điều gì khiến bạn tìm đến giải pháp này?', 'Bạn đã từng lo ngại điều gì nhất trước khi mua?', 'Bạn mô tả lợi ích lớn nhất nhận được là gì?'."
      ]
    },
    {
      "stepTitle": "Thu thập và Ẩn danh dữ liệu đa nguồn (VoC Data Collection)",
      "actions": [
        "Gom mẫu dữ liệu từ 3 nguồn: Khảo sát trực tiếp + Đánh giá công khai (tích cực lẫn tiêu cực) + Nhật ký câu hỏi thường gặp ở bộ phận Sales/CSKH.",
        "Loại bỏ tên thật, SĐT, email cá nhân trước khi đưa vào bảng phân tích để bảo mật dữ liệu."
      ]
    },
    {
      "stepTitle": "Mã hóa Chủ đề (Thematic Tagging) và Trích xuất Ngôn ngữ gốc",
      "actions": [
        "Phân loại từng câu trả lời vào 4 nhóm thẻ: (1) Nỗi đau & Động lực kích hoạt (Triggers), (2) Rào cản & Nỗi sợ (Objections), (3) Kết quả mong muốn (Outcomes), (4) Điểm chưa hài lòng (Friction).",
        "Lưu giữ nguyên văn những cụm từ đắt giá mà chính khách hàng tự nói ra (Sticky Phrases) thay vì tự ý biên tập sang ngôn ngữ chuyên môn."
      ]
    },
    {
      "stepTitle": "Chuyển hóa Insight thành Tài sản Nội dung và Sản phẩm",
      "actions": [
        "Dùng cụm từ gốc của khách hàng làm Tiêu đề quảng cáo (Ad Hooks) và Headline Landing Page.",
        "Biến nhóm 'Rào cản & Nỗi sợ' thành bộ FAQ, bài viết giải đáp hoặc video xử lý từ chối."
      ]
    },
    {
      "stepTitle": "Tổng hợp Báo cáo VoC và Đề xuất Hành động",
      "actions": [
        "Xếp hạng Top 5 vấn đề/mong muốn xuất hiện với tần suất cao nhất và đề xuất hành động cụ thể cho Marketing, Sales và Sản phẩm.",
        "Thiết lập lịch cập nhật kho dữ liệu VoC định kỳ hàng quý để theo dõi sự thay đổi trong tâm lý và ngôn ngữ khách hàng."
      ]
    }
  ],
  "rules": [
    "Quy tắc Vàng VoC Copywriting: Khách hàng tin ngôn ngữ của chính họ gấp nhiều lần ngôn ngữ bóng bẩy của người làm marketing; hãy dùng lại chính từ ngữ khách đã viết.",
    "Quy tắc 2 Phút Khảo sát: Mỗi câu hỏi thêm vào làm giảm tỷ lệ hoàn thành; ưu tiên hỏi ít nhưng đúng trọng tâm và có quà nhỏ (voucher/tài liệu) cảm ơn.",
    "Quy tắc Không hỏi dẫn dắt: Tránh hỏi 'Bạn có thấy sản phẩm A rất tuyệt vời không?'; hãy hỏi 'Trải nghiệm của bạn với sản phẩm A như thế nào?'."
  ],
  "pitfalls": [
    "Làm bảng khảo sát dài 20-30 câu khiến người dùng bỏ dở giữa chừng hoặc chọn bừa cho xong.",
    "Chỉ đọc các lời khen 5 sao mà bỏ qua dữ liệu cực kỳ giá trị từ những người suýt mua nhưng từ chối, hoặc khách đánh giá 2-3 sao.",
    "Thu thập xong để file nằm im trong thư mục mà không chuyển giao thành tiêu đề bài viết hay cải tiến trang bán hàng."
  ],
  "checklist": [
    "Bộ câu hỏi khảo sát VoC chuẩn 5-7 câu (kèm lời mời tham gia khảo sát).",
    "Bảng tổng hợp & Mã hóa Insight theo 4 nhóm (Động lực - Rào cản - Kết quả - Điểm nghẽn).",
    "Kho 10+ cụm từ đắt giá nguyên bản của khách hàng kèm gợi ý chuyển thành Ad Hook / Headline / Chủ đề bài viết.",
    "Checklist ẩn danh dữ liệu và quy trình cập nhật kho VoC hàng quý."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
