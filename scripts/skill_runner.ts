import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
