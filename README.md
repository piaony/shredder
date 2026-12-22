# 碎形 · SHRED & SHAPE

拖入一张照片，往下滑 —— 图片被粉碎机切成碎屑，落下后重新聚成 **心 / 蝶 / 猫 / 骷髅** 四种形态；形态由碎屑自身的颜色拼成，可随时切换。by **piaopiaony**

在线地址：https://piaony.github.io/shredder/

## 玩法

- **往下滑**：在画面上按住并向下拖，粉碎机头跟着下滑，划过的地方碎成碎屑。
- **滚轮 / 键盘 ↓ / 「一键粉碎」**：自动完成一次粉碎。
- **上传图片**：点击按钮、把图片拖进画面、或直接粘贴剪贴板里的图片。
- **重聚形态**：心 · 蝶 · 猫 · 骷髅，成片后点击可让碎屑重新飞向新形态。
- **粉碎效果**：可自选碎屑形状（细条 / 纸屑 / 碎块）、颗粒粗细（细 / 中 / 粗）、下落速度（慢 / 中 / 快）。
- **还原 / 再来一次**：碎屑飞回原位复原图片，或重新粉碎一次。

## 云端分享（二维码）

- 点「生成分享码 · 二维码」：图片在本机压缩（WebP，必要时 JPEG）后用 AES-GCM 加密，写入 **Supabase 项目 `tafei-cloud`（kwkewmhmxyjmzdjyutwa）的 `shredder_shares` 表**；密钥只写在分享链接的 `#` 片段里，不会发给服务器。
- 每条分享一个随机 id，互不影响；弹窗给出二维码 + 链接，可复制、可查看最近分享。
- 别人扫码 / 打开链接后进入同一张图的粉碎界面（形态、碎屑、颗粒、速度一并还原），并自动播一次粉碎重聚。
- 备用通道：Supabase 不可用时回退到公共粘贴服务 dpaste.com；再不行则退回到把数据直接放进链接的离线模式。
- 首次启用 Supabase 云端前，需要在 Supabase SQL Editor 运行一次 [`supabase-shares.sql`](supabase-shares.sql)（建表 + anon 插入/读取策略）。
- 分享链接格式：`https://piaony.github.io/shredder/#s=<shareId>&k=<key>`。

## 特点

- 纯前端单文件 `index.html`（另含内联的二维码库），零框架、无构建步骤；普通粉碎不上传任何数据。
- Canvas 2D 粒子系统：逐格取色生成碎屑，带重力、落地堆叠、贝塞尔弧线汇聚、轻微呼吸浮动。
- 适配手机（触摸滑动）与桌面（鼠标拖拽 / 滚轮）。

## 本地运行

直接用浏览器打开 `index.html`（分享功能需要 https 或 localhost 才能用 WebCrypto），或：

```bash
python3 -m http.server 8080
```

## 目录

- `index.html` — 网站全部内容（含内联的 qrcode-generator v1.4.4，MIT License，© Kazuhiko Arase）
- `supabase-shares.sql` — 云端分享表建表脚本（Supabase SQL Editor 运行一次）
- `qa.mjs` / `share-qa.mjs` — 无头浏览器自检脚本（Playwright，截图存 `shots/`）

## 第三方与署名

- 页面署名：**piaopiaony**
- 二维码生成：[qrcode-generator](https://github.com/kazuhikoarase/qrcode-generator) v1.4.4（MIT）
- 云端存储：Supabase 项目 tafei-cloud（主通道）；公共粘贴服务 dpaste.com（备用通道）
