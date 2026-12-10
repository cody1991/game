<div align="center">

# 荒野奇遇团 · Wilds Expedition

**长夜降临，灯塔熄灭。带上篝火旁的伙伴，在荒野浪潮中杀出一条路。**

[![在线试玩](https://img.shields.io/badge/▶%20在线试玩-GitHub%20Pages-e3bb77?style=for-the-badge)](https://cody1991.github.io/game/)
[![Godot 4](https://img.shields.io/badge/Godot-4.7-478cbf?style=for-the-badge&logo=godotengine&logoColor=white)](https://godotengine.org/)
[![GitHub stars](https://img.shields.io/github/stars/cody1991/game?style=for-the-badge&color=506a60)](https://github.com/cody1991/game/stargazers)

</div>

> **Demo 说明**：这是一个纯静态试玩版，**没有服务器和数据库**。装备、存档和本地战绩只保存在当前设备或浏览器里（清除浏览器站点数据会丢失）。网页版首次加载约 70MB，需要支持 WebAssembly 和 WebGL 2 的浏览器；手机端支持横屏触屏游玩。

![营地选人](docs/images/camp.jpg)

| 融合技实战（炽焰风暴） | 升级选卡与融合触发 |
| :---: | :---: |
| ![融合技能](docs/images/fusion.png) | ![技能选卡](docs/images/cards.png) |

## 游戏玩什么

类幸存者俯视角 2D 动作生存原型（Godot 4）：只需专心走位，角色会自动攻击和拾取金币；在无限延展的程序地形中迎战一波波升级的怪潮，构筑技能、合成融合技、刷装备，看看能撑过几轮 Boss，能不能见到 10 分钟后的**远古守卫**。

- **8 位冒险者**：岚灯、森果、霜尺、锈团、砂钉、蘑蘑、小尾、芽芽，各有专属初始技能与背景故事。
- **19 种技能 × 10 种融合技**：普通技能最高 8 级；任意一对配方技能都升到 **5 级**，下次选卡就有机会合成强力融合技，替换原技能。
- **动态怪潮与 Boss 循环**：近战史莱姆、蝙蝠、游魂、分裂怪、远程法师、蓄力冲锋怪、自爆怪、重甲虫、召唤巫师陆续登场；每 90 秒切换主题波次，小 Boss / 大 Boss / 森林巨像轮番上阵，600 秒迎来终极挑战**远古守卫**。
- **局外装备成长**：普通怪有概率、Boss 必掉装备（武器 / 头部 / 身体 / 脚部 / 饰品，普通 / 精良 / 稀有）。单局结束后金币与技能重置，**装备永久保留**，全角色共用仓库、各自穿戴。
- **本地战绩**：自动保存本机生存时间最长的 8 局记录。
- **零外部音效依赖**：BGM 与所有攻击、拾取、受击音效均为项目原创程序合成。

## 操作方式

| 场景 | 电脑端（键盘 / 鼠标） | 手机网页（请横屏） |
| --- | --- | --- |
| 移动 | `WASD` / 方向键 | 左侧虚拟摇杆拖动 |
| 选技能卡 | 点击卡片 或按 `1` `2` `3` | 直接点按卡片 |
| 暂停 / 结算 | `Esc` | 右上角暂停按钮（切竖屏自动暂停） |
| 营地快捷 | `E` 出发 · `Q` 换人 · `B` 装备 · `L` 战绩 | 直接点按界面按钮 |
| 实用开关 | `M` 静音 · `V` 切换华丽/简化特效 · `F11` 全屏 | 顶部全屏按钮（默认 30 帧轻量特效） |

<details>
<summary><b>🔥 10 种技能融合配方表（点击展开）</b></summary>

两个配方技能均达到 **5 级** 以上后，下次选卡即有机会刷出对应融合卡：

| 融合技能 | 配方（均 ≥ 5 级） | 效果 |
| --- | --- | --- |
| **雷暴潮** | 穿行水波 + 闪电 | 六向雷潮席卷四周 |
| **炽焰风暴** | 烈焰地带 + 水龙卷 | 三道火旋风横扫战场 |
| **冰晶刀阵** | 寒霜领域 + 旋转飞刃 | 冰刃环绕并冻结敌人 |
| **流星火雨** | 陨石 + 爆裂火球 | 连续落下火流星 |
| **星辉守护** | 护盾 + 震荡波 | 护盾抵挡并释放星环 |
| **雷鸣镰刃** | 回旋镰刃 + 连锁火花 | 回旋镰刃连锁放电 |
| **冰羽箭雨** | 散射箭 + 冰晶陷阱 | 冰箭散射并碎裂减速 |
| **荆棘刃鞭** | 长鞭 + 荆棘反击 | 挥舞荆棘并反击近敌 |
| **赤羽爆矢** | 散射箭 + 爆裂火球 | 扇形火箭命中后爆炸 |
| **霜陨冰华** | 陨石 + 冰晶陷阱 | 冰陨坠落冻结周围 |

</details>

<details>
<summary><b>🧭 8 位冒险者一览（点击展开）</b></summary>

| 角色 | 称号 | 初始技能 |
| --- | --- | --- |
| **岚灯** | 雷灯探险家 | 闪电 |
| **森果** | 森林拾荒者 | 长鞭 |
| **霜尺** | 冰原制图师 | 子弹 + 寒霜领域 |
| **锈团** | 拾荒机械伙伴 | 护盾 |
| **砂钉** | 荒野机械师 | 散射箭 |
| **蘑蘑** | 菌林药师 | 烈焰地带 + 生命恢复 |
| **小尾** | 狐族信使 | 旋转飞刃 |
| **芽芽** | 森林冒险者 | 穿行水波 |

</details>

<details>
<summary><b>🛠️ 本地运行、试玩融合技与部署（开发者）</b></summary>

- **运行项目**：用 Godot 4 打开 `project.godot` 按 F5，或在目录内执行 `godot --path .`。
- **直达融合技试玩**：双击 `融合技能试玩.command`（或 `godot --path . -- --fusion-preview`），按 `1`–`9` 和 `0` 直接切换体验全部 10 种融合技，`Esc` 退出，不影响存档。
- **运行全部测试**：`tools/run_tests.sh`（使用隔离的 actor，不碰真实存档）。
- **发布到 GitHub Pages**：`tools/deploy_pages.sh`（导出 Web 并推送到 `gh-pages` 分支）。
- **重新生成音频 / 像素帧**：`python3 tools/make_audio.py`、`python3 tools/make_pixel_heroes.py`（需 Pillow）。
- 更多导出细节见 [`docs/release-guide.md`](docs/release-guide.md)，数值平衡评测见 [`docs/balance-evaluation.md`](docs/balance-evaluation.md)。

</details>

## Star History

<a href="https://www.star-history.com/#cody1991/game&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=cody1991/game&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=cody1991/game&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=cody1991/game&type=Date" />
 </picture>
</a>
