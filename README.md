# BIN STUDIO — V2.1 + VERMILION SLASH

在现线上网站（原版互动图 + 中英文切换 + 品牌开场 + 全屏菜单 + 景深定焦）
基础上新增两套品牌交互。未部署线上，等验收后拍板。

> 2026-12-18 按斌要求：印章与图纸卷已撤掉，点击物体回到景深定焦
>（选中推近、其余缩小淡下，再点或 RESET 还原）。

## VERMILION SLASH 朱砂切割转场

导航切换时朱砂细线左下→右上划过，深黑双板合拢成切割带，
中点换页，再沿切口裂开揭示新页。桌面 700ms / 手机 500ms，
连续点击只认最后一个目标，支持浏览器前进后退，
减少动态效果时简化为淡入。遮罩 `pointer-events:none` 不挡点击。

## 鼠标

原生鼠标（2026-12-18 试过自定义朱砂指针，斌觉得不好，已整套撤掉）。
装置区 crosshair、物体 grab、按钮 pointer 等原生形态保留，圆形按钮磁吸保留。

## 文件清单

- `index.html` — 页面结构与转场遮罩
- `styles.css` — 全站样式；文件尾部为 VERMILION SLASH 转场
- `script.js` — 互动图手势、菜单、中英切换、开场与转场逻辑
- `pointer.js` — 拖动/点击手势状态机（区分拖动与点击）
- `assets/logo/` — 定稿 Logo 与 favicon
- `tests/` — `drag.test.js`（20 次拖动）、`slash.test.js`（10 次连点切换），
  `node tests/xxx.test.js` 直接跑

## 运行与部署

本地：直接打开 `index.html`，或 `python3 -m http.server 8000`
后访问 `localhost:8000`。无构建步骤、无第三方依赖。

部署：沿用现有 GitHub 仓库 `3166292418-tech/bin-studio` +
Cloudflare Pages（构建命令 `bash build.sh`、输出 `dist`）的分片方式，
把本包文件按原结构打包替换后推送即可自动部署到 yangyang.bee.al。
本包尚未覆盖线上。
