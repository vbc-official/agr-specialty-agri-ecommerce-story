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
  "id": "400",
  "slug": "agr-specialty-agri-ecommerce-story",
  "title": "Xây dựng câu chuyện thương hiệu và bán đặc sản nông nghiệp trên sàn TMĐT",
  "description": "Hướng dẫn xây dựng câu chuyện thương hiệu nông sản bản địa chạm cảm xúc, tối ưu gian hàng Shopee/TikTok Shop/OCOP Mall, đóng gói chống va đập cho nông sản tươi/chế biến, kiểm soát tỷ lệ hoàn hàng và tuân thủ quy định pháp lý bán thực phẩm trên sàn TMĐT.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin đặc sản & USP",
      "detail": "Tên sản phẩm (tươi hay chế biến khô/đóng lọ), vùng trồng, chứng nhận (OCOP, VietGAP, Hữu cơ), giá bán lẻ mục tiêu và biên lợi nhuận gộp."
    },
    {
      "field": "Hồ sơ pháp lý gian hàng",
      "detail": "Giấy ĐKKD/HTX, Giấy chứng nhận ATTP, Bản tự công bố sản phẩm và giấy đăng ký nhãn hiệu (nếu vào Shopee Mall/TikTok Shop Mall)."
    },
    {
      "field": "Năng lực đóng gói & vận chuyển",
      "detail": "Hạn sử dụng (Shelf-life), điều kiện bảo quản (nhiệt độ thường hay cần lạnh), quy cách đóng gói chống sốc hiện tại."
    },
    {
      "field": "Tài nguyên nội dung",
      "detail": "Hình ảnh/video thực tế tại vườn, quy trình thu hoạch, chế biến thủ công và gương mặt người nông dân/chủ thể."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Hoàn thiện điều kiện pháp lý mở gian hàng thực phẩm trên sàn TMĐT",
      "actions": [
        "Chuẩn bị đầy đủ Giấy chứng nhận cơ sở đủ điều kiện ATTP (hoặc cam kết ATTP theo quy định nếu thuộc diện miễn) và Bản tự công bố sản phẩm để đăng tải khi sàn kiểm duyệt ngành hàng Thực phẩm & Đồ uống.",
        "Thiết kế bao bì và nhãn phụ có đầy đủ ngày sản xuất, hạn sử dụng, thành phần, hướng dẫn bảo quản và thông tin chịu trách nhiệm sản phẩm."
      ]
    },
    {
      "stepTitle": "Xây dựng Câu chuyện thương hiệu bản địa (Brand Storytelling) và Bộ ảnh chuẩn sàn",
      "actions": [
        "Khai thác 3 trụ cột câu chuyện thật: Nguồn gốc thổ nhưỡng ('Từ vùng đất...'), Quy trình tử tế ('Thu hái đúng độ chín, không chất bảo quản...'), và Giá trị cộng đồng ('Mỗi đơn hàng đồng hành cùng X hộ nông dân').",
        "Sản xuất bộ ảnh sản phẩm rõ nét kèm ảnh chứng nhận (OCOP/VietGAP/Test kiểm nghiệm) và video ngắn 15-45 giây quay trực tiếp tại vườn/xưởng để chạy TikTok Shop và livestream tại vườn."
      ]
    },
    {
      "stepTitle": "Thiết kế cấu trúc giá sàn TMĐT (Pricing) và Combo tăng giá trị đơn (AOV)",
      "actions": [
        "Tính giá bán trên sàn đã bao gồm đầy đủ: Phí sàn + Phí thanh toán + Phí Freeship Xtra + Thuế GTGT/TNCN/TNDN + Chi phí hộp carton/chống sốc + Dự phòng tỷ lệ hoàn hàng (2-5%).",
        "Tạo các Combo dùng thử, Combo quà tặng đặc sản hoặc phân loại trọng lượng (250g, 500g, 1kg) để tối ưu phí vận chuyển và tăng giá trị đơn hàng trung bình."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa quy trình đóng gói chống sốc và kiểm soát nông sản tươi đi tỉnh",
      "actions": [
        "Đối với nông sản tươi (trái cây): chỉ bán online các loại chịu va đập khá (cam, bưởi, ổi, bơ xanh, xoài ương), bọc xốp lưới từng quả, dùng thùng carton 5 lớp có lỗ thoáng và bật kênh vận chuyển Hỏa tốc/Nhanh.",
        "Đối với đặc sản chế biến/lọ thủy tinh: quấn xốp nổ tối thiểu 3 lớp, chèn vách ngăn carton và dán tem 'Hàng dễ vỡ - Thực phẩm xử lý ngay'."
      ]
    },
    {
      "stepTitle": "Vận hành CSKH, xử lý khiếu nại và mở rộng tệp khách hàng trung thành",
      "actions": [
        "Thiết lập chính sách '1 đổi 1 hoặc hoàn tiền ngay trong 24h nếu hàng hư hỏng do vận chuyển' (kèm ảnh/video mở hộp) để nhận đánh giá 5 sao thay vì tranh cãi với khách.",
        "Đính kèm thiệp cảm ơn có mã QR kể chuyện vùng trồng và hướng dẫn bảo quản/chế biến món ngon vào mỗi kiện hàng."
      ]
    }
  ],
  "rules": [
    "Công thức tính giá bán sàn TMĐT không bị lỗ: `Giá bán sàn = (Giá vốn + Chi phí đóng gói + Lợi nhuận mục tiêu) / (1 - % Phí sàn - % Phí thanh toán - % Phí Freeship/Voucher - % Thuế - % Dự phòng hoàn hàng)`.",
    "Quy tắc 3 giây đầu video bán nông sản: Phải đưa hình ảnh thật tại vườn/thu hoạch/cắt thử sản phẩm chín mọng lên ngay 3 giây đầu tiên trước khi giới thiệu giá.",
    "Ngưỡng an toàn vận chuyển nông sản tươi đường bộ: Thời gian giao hàng của đơn vị vận chuyển phải nhỏ hơn 50% thời gian chín/hư hỏng tự nhiên của sản phẩm ở nhiệt độ thường."
  ],
  "pitfalls": [
    "Tính giá bán trên sàn bằng cách lấy giá bán tại vườn cộng thêm vài nghìn đồng, quên trừ 15-22% tổng các loại phí sàn, thuế và chi phí hộp xốp nên càng bán càng lỗ.",
    "Bán trái cây đã chín mềm qua giao hàng tiêu chuẩn mất 3-5 ngày khiến hàng tới tay khách bị thối nhũn, nhận bão đánh giá 1 sao và bị khóa gian hàng.",
    "Quảng cáo công dụng đặc sản (như mật ong, tinh bột nghệ, trà thảo mộc) bằng các từ ngữ 'chữa bách bệnh', 'trị tiểu đường' vi phạm chính sách sàn và luật quảng cáo."
  ],
  "checklist": [
    "Khung Câu chuyện thương hiệu nông sản bản địa và Kịch bản video ngắn quay tại vườn",
    "Bảng Excel tính giá bán trên sàn TMĐT (bao gồm phí sàn, thuế, đóng gói và dự phòng hoàn)",
    "Quy trình đóng gói chuẩn (SOP) cho nông sản tươi và đặc sản lọ thủy tinh/khô",
    "Checklist hồ sơ pháp lý ATTP cần thiết để mở gian hàng chính hãng trên Shopee/TikTok Shop"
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
