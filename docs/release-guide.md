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

## GitHub Pages

网页版是纯静态 Demo，没有服务器和数据库，部署在 https://cody1991.github.io/game/ 。

```sh
tools/run_tests.sh          # 全部测试，不会写入真实存档
tools/deploy_pages.sh       # 导出 Web 并强制推送到 gh-pages 分支
tools/deploy_pages.sh --no-push   # 只导出到 build/web
```

`gh-pages` 分支只保存导出产物，每次发布都会被覆盖；源码在 `main`。Web 导出关闭了多线程（`variant/thread_support=false`），不需要 COOP/COEP 响应头，所以可以直接放在 GitHub Pages 上。加载页的 Demo 提示来自导出预设里的 `html/head_include`。

战绩只保存在本地存档的 `records` 字段（最多 8 局）。旧版本存档中的线上排行榜数据（`leaderboard`）会在下次结算时删除。

## itch.io

新建游戏页面，将项目类型选为 HTML，上传包含 `index.html` 的网页 ZIP，勾选“在浏览器中运行”。Mac ZIP 可作为同一页面的独立下载文件上传并标记 macOS。先设置为草稿并自行试玩，确认介绍、素材、操作方式、版权与页面设置，再公开页面。

Mac 测试包使用临时签名，未经 Apple Developer ID 签名及公证；从网络下载后可能被 Gatekeeper 拦截。面向公众分发前应使用自己的 Developer ID 证书签名并完成公证。Web 使用无多线程的导出配置；仍需通过浏览器支持 WebAssembly 和 WebGL 2。

Godot 与第三方组件许可见 `LICENSES/GODOT-AND-THIRD-PARTY.txt`，内置字体许可见 `assets/fonts/OFL.txt`。
