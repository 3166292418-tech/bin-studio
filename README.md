# BIN STUDIO — V2.1 + VERMILION SLASH

在现线上网站（中英文切换 + 品牌开场 + 全屏菜单）
基础上新增两套品牌交互。未部署线上，等验收后拍板。

> 2026-12-18 按斌要求：印章与图纸卷已撤掉；首页右侧互动图也撤掉，
> 首页第一屏铺满原创轨道图（assets/art/hero-orbit.jpg，等高线星球藏 B + 朱砂斜切，
> 以斌提供的参考图为灵感重新生成，非原图），
> 进网页就是这张图；其他栏目与版式不动。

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
- `script.js` — 菜单、中英切换、开场与转场逻辑
- `assets/logo/` — 定稿 Logo 与 favicon；`assets/art/` — 首页轨道作品图
- `tests/` — `slash.test.js`（10 次连点切换），`node tests/slash.test.js` 直接跑

## 运行与部署

本地：直接打开 `index.html`，或 `python3 -m http.server 8000`
后访问 `localhost:8000`。无构建步骤、无第三方依赖。

部署：沿用现有 GitHub 仓库 `3166292418-tech/bin-studio` +
Cloudflare Pages（构建命令 `bash build.sh`、输出 `dist`）的分片方式，
把本包文件按原结构打包替换后推送即可自动部署到 yangyang.bee.al。
本包尚未覆盖线上。
