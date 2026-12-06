# latexmkrc — latexmk 配置
# 1. 使用 XeLaTeX
# 2. 中间文件统一放在 .tmp
# 3. 启动时自动创建 .tmp，避免 "Could not find file '.tmp'"

use File::Path qw(make_path);

$pdf_mode = 5;          # 5 = XeLaTeX
$aux_dir  = '.tmp';

make_path($aux_dir) unless -d $aux_dir;
