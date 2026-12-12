# YouTube 最高画质免安装下载器（4K/8K 原画版）

Windows 一键包：双击批处理脚本，粘贴链接，即可把视频按最高画质下载并无损封装为 MKV。免安装、免登录（默认模式）。

不止 YouTube：底层是 yt-dlp，**多数平台的公开链接视频都能下**，例如 Bilibili、X（推特）、TikTok、Instagram、Facebook 等，粘贴链接即可。部分平台（如 Instagram、Facebook）或高画质内容（如 B 站 1080P 高码率/4K）需要登录态，可用脚本内置的 cookies 模式；加密/DRM 保护的内容下不了。

## 下载

到本仓库的 **Releases** 页面下载 `YouTube自动下载器.zip`（约 191MB），解压到任意文件夹即可。

压缩包内含：

| 文件 | 作用 |
| --- | --- |
| `YouTube全自动下载器.bat` | 菜单脚本（本仓库源码即此文件） |
| `yt-dlp.exe` | 下载核心 |
| `ffmpeg.exe` / `ffprobe.exe` | 音视频无损合并 |
| `deno.exe` | JS 解析引擎，解锁完整 4K/8K 原画流（缺了容易被降到 360p） |
| `Downloads/` | 下载输出目录 |

## 使用

双击 `YouTube全自动下载器.bat`，按菜单选择：

1. **下载单个视频 / 整个播放列表** — 粘贴链接回车，8 线程拉取最高画质视频流+音频流，合并为 MKV 存入 `Downloads`
2. **批量下载** — 把链接逐行写进同目录 `urls.txt`，自动跳过已下载的（记录在 `Downloads/downloaded.txt`）
3. **更新 yt-dlp** — 一键更新到最新版
4. **打开下载文件夹**
5. **切换认证模式** — 四种模式应对不同风控情况：
   - 标准免登录（推荐默认，配合 deno 拉 4K/8K 原画）
   - 读取同目录 `cookies.txt`（备用登录态，绕过风控/受限视频）
   - 本机 Firefox 浏览器登录态
   - TV/安卓接口备用模式（部分视频可能降级）

## cookies 使用教程

默认免登录模式下，YouTube 公开视频一般可直接下载。但以下情况需要登录态（cookies）：

- Instagram、Facebook 等平台拦截未登录请求
- Bilibili 1080P 高码率 / 4K 等需要登录或大会员的画质
- X 的敏感/年龄限制内容、YouTube 的年龄限制或会员视频
- 频繁下载触发平台风控（提示 “Sign in to confirm you're not a bot” 之类）

### 方法一：导出 cookies.txt（推荐）

1. 在浏览器安装扩展 **Get cookies.txt LOCALLY**（Chrome / Edge / Firefox 都有，注意认准带 LOCALLY 的版本，它只在本地导出、不上传）
2. 登录目标平台（如 YouTube、Bilibili），打开该网站任意页面
3. 点击扩展图标，选择导出，保存为 `cookies.txt`
4. 把 `cookies.txt` 放到脚本同一文件夹，重新运行脚本 — 启动时会自动识别并切换到 cookies 模式，菜单顶部会显示当前认证模式
5. 一个 `cookies.txt` 只能对应一个平台的登录态；换平台下载时重新导出覆盖即可

### 方法二：Firefox 登录态

菜单选 [5] 切换认证模式 → [3]，直接读取本机 Firefox 的登录态，前提是已在 Firefox 里登录目标平台。Chrome 新版对 cookies 做了应用绑定加密，直接读取经常失败，所以不提供 Chrome 读取模式，用方法一导出即可。

### 安全提醒

- **cookies 等于你的登录凭证**，拿到的人可以冒充你登录。不要分享给任何人，不要上传到 GitHub 或网盘公开链接
- cookies 会过期，失效后重新导出一份覆盖即可
- 本仓库的 `.gitignore` 已忽略 `cookies.txt`，防止误提交

## 校验

Releases 压缩包及各组件的 SHA256 见 [`SHA256SUMS.txt`](SHA256SUMS.txt)，下载后可自行核对文件完整性。

## 组件来源与授权

本仓库原创部分仅为批处理脚本。压缩包内的第三方组件来自各自官方项目：

- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense
- [FFmpeg](https://ffmpeg.org/) — LGPL/GPL，源码见官网
- [Deno](https://deno.com/) — MIT

请仅下载你有权保存的内容，并遵守各平台服务条款与当地法律法规。本工具仅供个人学习与备份使用。
