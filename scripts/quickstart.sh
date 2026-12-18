#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="400"
SKILL_SLUG="agr-specialty-agri-ecommerce-story"
REPO_URL="https://github.com/vbc-official/agr-specialty-agri-ecommerce-story.git"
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
  printf '  - %s: %s\n' "Thông tin đặc sản & USP" "Tên sản phẩm (tươi hay chế biến khô/đóng lọ), vùng trồng, chứng nhận (OCOP, VietGAP, Hữu cơ), giá bán lẻ mục tiêu và biên lợi nhuận gộp."
  printf '  - %s: %s\n' "Hồ sơ pháp lý gian hàng" "Giấy ĐKKD/HTX, Giấy chứng nhận ATTP, Bản tự công bố sản phẩm và giấy đăng ký nhãn hiệu (nếu vào Shopee Mall/TikTok Shop Mall)."
  printf '  - %s: %s\n' "Năng lực đóng gói & vận chuyển" "Hạn sử dụng (Shelf-life), điều kiện bảo quản (nhiệt độ thường hay cần lạnh), quy cách đóng gói chống sốc hiện tại."
  printf '  - %s: %s\n' "Tài nguyên nội dung" "Hình ảnh/video thực tế tại vườn, quy trình thu hoạch, chế biến thủ công và gương mặt người nông dân/chủ thể."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Khung Câu chuyện thương hiệu nông sản bản địa và Kịch bản video ngắn quay tại vườn"
  printf '%s\n' "2. [ ] Bảng Excel tính giá bán trên sàn TMĐT (bao gồm phí sàn, thuế, đóng gói và dự phòng hoàn)"
  printf '%s\n' "3. [ ] Quy trình đóng gói chuẩn (SOP) cho nông sản tươi và đặc sản lọ thủy tinh/khô"
  printf '%s\n' "4. [ ] Checklist hồ sơ pháp lý ATTP cần thiết để mở gian hàng chính hãng trên Shopee/TikTok Shop"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
