#!/usr/bin/env python3
"""Python runner and input validator for agr-specialty-agri-ecommerce-story."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
