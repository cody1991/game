# 发布试玩版

本项目的导出预设使用 Godot 4.7.2 和相同版本的导出模板。输出目录 `build/` 不纳入版本管理。

## 本地导出

```sh
mkdir -p build/macos build/web
touch build/.gdignore
godot --headless --path . --editor --quit
godot --headless --path . --export-release "macOS" "build/macos/荒野奇遇团.app"
godot --headless --path . --export-release "Web" "build/web/index.html"
```

网页目录应通过 HTTP 服务访问，例如 `python3 -m http.server 8000 --directory build/web`，然后打开 `http://localhost:8000/`。Web 存档位于浏览器存储，和 Mac 应用存档独立；清除浏览器站点数据可能删除存档。

## Netlify 排行榜

游戏页面使用同源 `/api/leaderboard`。`netlify/functions/leaderboard.mjs` 提供接口，`netlify/database/migrations/001_leaderboard.sql` 建立玩家和成绩表；`netlify.toml` 指定网页及函数目录。先运行 `npm ci`、按上面步骤导出 Web，再使用 Netlify CLI 链接到目标项目并部署，或将项目配置为从源码构建。数据库需要在 Netlify 的项目中启用；Netlify Database 会提供 `NETLIFY_DB_URL`，并在支持迁移的部署流程中应用迁移。若使用外部 PostgreSQL，可在服务端设置 `DATABASE_URL` 并先执行同一 SQL。数据库凭据只保存在服务端环境变量，不能写入游戏文件。

仅把 `build/web` 拖入静态托管不会带上 Functions 和数据库，排行榜会显示不可用。普通静态 HTTP 本地试玩也是如此。部署后检查 `/api/leaderboard` 返回 JSON，并在浏览器里完成一局，确认排行榜出现该成绩。客户端提供的成绩可被篡改，此排行榜仅供休闲试玩，不适合奖励或竞技结算。

在网页中按 L 或点击营地排行榜进入；匿名身份和待上传成绩保存在当前浏览器。网络失败时保留待上传成绩，重开游戏或打开排行榜会重试；成功后按玩家展示最佳生存时间。昵称修改也会重新同步已有成绩。Mac 本地版本默认不连接线上排行榜，可通过 `SCAVENGER_LEADERBOARD_URL` 环境变量配置兼容的服务地址。

## itch.io

新建游戏页面，将项目类型选为 HTML，上传包含 `index.html` 的网页 ZIP，勾选“在浏览器中运行”。Mac ZIP 可作为同一页面的独立下载文件上传并标记 macOS。先设置为草稿并自行试玩，确认介绍、素材、操作方式、版权与页面设置，再公开页面。

Mac 测试包使用临时签名，未经 Apple Developer ID 签名及公证；从网络下载后可能被 Gatekeeper 拦截。面向公众分发前应使用自己的 Developer ID 证书签名并完成公证。Web 使用无多线程的导出配置；仍需通过浏览器支持 WebAssembly 和 WebGL 2。

Godot 与第三方组件许可见 `LICENSES/GODOT-AND-THIRD-PARTY.txt`，内置字体许可见 `assets/fonts/OFL.txt`。
