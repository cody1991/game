<div align="center">

# 荒野奇遇团 · Wilds Expedition

**长夜降临，灯塔熄灭。带上篝火旁的伙伴，在荒野浪潮中杀出一条路。**

[![在线试玩](https://img.shields.io/badge/▶%20在线试玩-GitHub%20Pages-e3bb77?style=for-the-badge)](https://cody1991.github.io/game/)
[![Godot 4](https://img.shields.io/badge/Godot-4.7-478cbf?style=for-the-badge&logo=godotengine&logoColor=white)](https://godotengine.org/)
[![GitHub stars](https://img.shields.io/github/stars/cody1991/game?style=for-the-badge&color=506a60)](https://github.com/cody1991/game/stargazers)

</div>

> **Demo 说明**：这是一个纯静态试玩版，**没有服务器和数据库**。装备、存档和本地战绩只保存在当前设备或浏览器里（清除浏览器站点数据会丢失）。网页版首次加载约 70MB，需要支持 WebAssembly 和 WebGL 2 的浏览器；手机端支持横屏触屏游玩。

## 游戏实机画面

| 营地选人 | 融合技实战（炽焰风暴） |
| :---: | :---: |
| ![营地选人](docs/images/camp.jpg) | ![融合技能](docs/images/fusion.png) |
| **升级选卡与融合触发** | **局外装备仓库** |
| ![技能选卡](docs/images/cards.png) | ![装备仓库](docs/images/equipment.jpg) |

## 核心玩法

俯视角 2D 类幸存者动作生存原型（Godot 4）。你只需专注走位，角色会**自动攻击并拾取金币**；在无限延展的程序地形中迎战不断升级的怪潮，构筑技能、合成融合技、刷装备，挑战循环登场的 Boss 与 10 分钟后的**远古守卫**。

- **选卡节奏**：金币从 5 枚起每轮 +3（5 / 8 / 11…）触发三选一；已有未满级技能时，普通选卡**保底至少 1 张已学技能升级**，更容易凑齐融合。
- **地形博弈**：树木、岩石与湖泊会阻挡玩家与己方子弹，但怪物可穿过地形——注意别把自己逼进死角。
- **局外保留**：单局结束后金币与技能重置，**拾取的装备永久保留**，全角色共用仓库、各自穿戴；本机自动记录生存最久的 8 局战绩。
- **原创程序音效**：BGM 与所有攻击、拾取、受击音效均为程序合成，无外部音频依赖。

---

## 🧭 8 位冒险者

每位角色拥有独立的初始技能与背景故事，在营地随时切换出战：

| 立绘 | 角色 / 称号 | 初始技能 | 背景故事 |
| :---: | :---: | :---: | --- |
| <img src="assets/characters/landeng_concept.png" width="52" alt="岚灯" /> | **岚灯**<br/><sub>雷灯探险家</sub> | <img src="docs/images/skills/lightning.png" width="28" alt="闪电" /><br/>闪电 | 旧灯里传来父亲的声音，指引岚灯踏上寻找灯塔的旅途。 |
| <img src="assets/characters/senguo_concept.png" width="52" alt="森果" /> | **森果**<br/><sub>森林拾荒者</sub> | <img src="docs/images/skills/whip.png" width="28" alt="长鞭" /><br/>长鞭 | 寻找逐渐消失的果林，却发现森林正悄悄藏起一些地方。 |
| <img src="assets/characters/shuangchi_concept.png" width="52" alt="霜尺" /> | **霜尺**<br/><sub>冰原制图师</sub> | <img src="docs/images/skills/bullet.png" width="28" alt="子弹" /> <img src="docs/images/skills/frost.png" width="28" alt="寒霜领域" /><br/>子弹 + 寒霜领域 | 每次回到营地，地图上的线条都会悄悄改变。她决定查明原因。 |
| <img src="assets/characters/xiutuan_concept.png" width="52" alt="锈团" /> | **锈团**<br/><sub>拾荒机械伙伴</sub> | <img src="docs/images/skills/shield.png" width="28" alt="护盾" /><br/>护盾 | 忘了自己的来处，却会在灯塔遗迹附近播放残缺的摇篮曲。 |
| <img src="assets/characters/shading_concept.png" width="52" alt="砂钉" /> | **砂钉**<br/><sub>荒野机械师</sub> | <img src="docs/images/skills/spread.png" width="28" alt="散射箭" /><br/>散射箭 | 想造一辆穿越荒野的车，却总把零件先拿去修好营地。 |
| <img src="assets/characters/momo_concept.png" width="52" alt="蘑蘑" /> | **蘑蘑**<br/><sub>菌林药师</sub> | <img src="docs/images/skills/firefield.png" width="28" alt="烈焰地带" /> <img src="docs/images/skills/regen.png" width="28" alt="生命恢复" /><br/>烈焰地带 + 生命恢复 | 寻找唤醒沉睡之人的菌种，也提防森林深处模仿人声的蘑菇。 |
| <img src="assets/characters/xiaowei_concept.png" width="52" alt="小尾" /> | **小尾**<br/><sub>狐族信使</sub> | <img src="docs/images/skills/orbit.png" width="28" alt="旋转飞刃" /><br/>旋转飞刃 | 随身带着一封未送出的信，收信人的村庄已从地图上消失。 |
| <img src="assets/characters/yaya_concept.png" width="52" alt="芽芽" /> | **芽芽**<br/><sub>森林冒险者</sub> | <img src="docs/images/skills/waterwave.png" width="28" alt="穿行水波" /><br/>穿行水波 | 寻找四季落雨的花园，她的叶伞偶尔会在无风时自己指向远方。 |

---

## ⚡ 19 种基础技能图鉴

所有基础技能最高可升至 **8 级**，伤害随角色装备攻击力叠加。

### 初始技能（8 种）

| 图标 | 技能 | 定位 | 机制与升级成长 |
| :---: | :---: | :---: | --- |
| <img src="docs/images/skills/whip.png" width="42" alt="长鞭" /> | **长鞭** | 近战扇形 | 自动朝最近敌人挥出宽幅扇形斩击。升级缩短冷却（最快 0.25s）、扩大攻击半径并提升伤害。 |
| <img src="docs/images/skills/bullet.png" width="42" alt="子弹" /> | **子弹** | 远程单体 | 自动锁定 1000 范围内最近敌人发射高速弹丸。升级大幅加快射速（最快 0.25s）并提高伤害。 |
| <img src="docs/images/skills/shield.png" width="42" alt="护盾" /> | **护盾** | 防御 / 近身 | 周期性震击周围敌人，且**可抵挡一次伤害或敌方弹丸**（触发后进入充能，升级缩短充能至最短 3s）。 |
| <img src="docs/images/skills/lightning.png" width="42" alt="闪电" /> | **闪电** | 多目标雷击 | 自动劈向 270 范围内最近的多个敌人（数量 = 等级 + 1）。升级增加打击目标数、伤害并缩短冷却。 |
| <img src="docs/images/skills/orbit.png" width="42" alt="旋转飞刃" /> | **旋转飞刃** | 环绕持续 | 飞刃围绕角色持续旋转切割靠近的敌人（每 0.22s 判定一次）。升级增加飞刃数量与伤害。 |
| <img src="docs/images/skills/spread.png" width="42" alt="散射箭" /> | **散射箭** | 扇形群攻 | 向目标方向齐射扇形箭雨（箭矢数 = 等级 + 2）。升级增加箭矢数量、加快射速并提升单箭伤害。 |
| <img src="docs/images/skills/firefield.png" width="42" alt="烈焰地带" /> | **烈焰地带** | 区域持续 | 在敌人脚下生成持续 3 秒的火焰区域，周期灼烧范围内所有敌人。升级扩大火海半径并缩短冷却。 |
| <img src="docs/images/skills/waterwave.png" width="42" alt="穿行水波" /> | **穿行水波** | 直线穿透 | 发射一道可**穿透整排敌人**的水波，对沿途每个目标造成伤害。升级提升伤害并缩短冷却。 |

### 进阶技能（11 种）

| 图标 | 技能 | 定位 | 机制与升级成长 |
| :---: | :---: | :---: | --- |
| <img src="docs/images/skills/frost.png" width="42" alt="寒霜领域" /> | **寒霜领域** | 控场光环 | 常驻减速光环，持续降低周围敌人的移动速度（最低降至 45%）。升级扩大光环覆盖范围并增强减速。 |
| <img src="docs/images/skills/magnet.png" width="42" alt="金币磁铁" /> | **金币磁铁** | 功能增益 | 扩大金币与掉落物的自动拾取半径，大幅提升走位吃经验选卡的效率。 |
| <img src="docs/images/skills/regen.png" width="42" alt="生命恢复" /> | **生命恢复** | 续航回复 | 周期性回复 1 点生命值。升级大幅缩短回复间隔（1 级 12s，满级最快 2.8s）。 |
| <img src="docs/images/skills/meteor.png" width="42" alt="陨石" /> | **陨石** | 延迟爆发 | 标记敌人位置，0.75 秒后陨石坠落造成高额范围爆炸伤害。升级显著扩大爆炸半径、伤害并缩短冷却。 |
| <img src="docs/images/skills/pulse.png" width="42" alt="震荡波" /> | **震荡波** | 周围清场 | 以自身为中心释放大范围环形冲击波，清除近身怪群。升级扩大冲击半径（125 起每级 +15）并缩短冷却。 |
| <img src="docs/images/skills/fireball.png" width="42" alt="爆裂火球" /> | **爆裂火球** | 远程爆炸 | 发射追踪方向的火球，命中目标后产生范围爆炸溅射周围敌人。升级扩大爆炸范围并加快施放。 |
| <img src="docs/images/skills/thorns.png" width="42" alt="荆棘反击" /> | **荆棘反击** | 受击反伤 | 被敌人近身碰撞时自动爆发一圈荆棘反击，伤害周围所有敌人。升级扩大反击范围与伤害。 |
| <img src="docs/images/skills/tornado.png" width="42" alt="水龙卷" /> | **水龙卷** | 聚怪持续 | 释放缓慢推进的龙卷风（持续 3.2s），持续**牵引普通小怪**并周期造成伤害。升级增大风眼范围并缩短冷却。 |
| <img src="docs/images/skills/chain.png" width="42" alt="连锁火花" /> | **连锁火花** | 弹射雷电 | 释放电弧在附近敌人之间连续跳跃（跳跃次数 = 等级 + 2）。升级增加弹射次数与伤害。 |
| <img src="docs/images/skills/scythe.png" width="42" alt="回旋镰刃" /> | **回旋镰刃** | 往返穿透 | 掷出回旋镰刀，飞出与返回途中**两次穿透**沿途敌人并分别造成伤害。升级提升伤害与施放频率。 |
| <img src="docs/images/skills/ice_trap.png" width="42" alt="冰晶陷阱" /> | **冰晶陷阱** | 陷阱控场 | 在身前布置最多 6 枚冰晶陷阱（持续 9s）；敌人踩中后 0.65s 引爆，造成范围伤害并附带强力减速。 |

---

## 🔥 10 种技能融合配方

当配方中的**两个基础技能都达到 5 级或以上**时，下次选卡就会刷出金色融合卡。选择融合会**替换掉两个原技能**（仅本局生效），换取质变级清场能力：

| 融合技能 | 合成配方（均 ≥ 5 级） | 实战效果 |
| :---: | :---: | --- |
| **雷暴潮** | <img src="docs/images/skills/waterwave.png" width="32" alt="穿行水波" /> + <img src="docs/images/skills/lightning.png" width="32" alt="闪电" /><br/><sub>穿行水波 + 闪电</sub> | 每 1.35s 向四周**六方向**同时发出高伤穿透雷潮，自带环形电波。 |
| **炽焰风暴** | <img src="docs/images/skills/firefield.png" width="32" alt="烈焰地带" /> + <img src="docs/images/skills/tornado.png" width="32" alt="水龙卷" /><br/><sub>烈焰地带 + 水龙卷</sub> | 召唤**三道巨型火旋风**横扫战场（持续 4.5s），持续拉扯小怪并在沿途留下灼烧火海。 |
| **冰晶刀阵** | <img src="docs/images/skills/frost.png" width="32" alt="寒霜领域" /> + <img src="docs/images/skills/orbit.png" width="32" alt="旋转飞刃" /><br/><sub>寒霜领域 + 旋转飞刃</sub> | 环绕冰刃高频切割周围敌人，每次命中附带 2 秒冰冻减速。 |
| **流星火雨** | <img src="docs/images/skills/meteor.png" width="32" alt="陨石" /> + <img src="docs/images/skills/fireball.png" width="32" alt="爆裂火球" /><br/><sub>陨石 + 爆裂火球</sub> | 连续在战场降下多颗大范围火流星，高频轰炸密集怪群。 |
| **星辉守护** | <img src="docs/images/skills/shield.png" width="32" alt="护盾" /> + <img src="docs/images/skills/pulse.png" width="32" alt="震荡波" /><br/><sub>护盾 + 震荡波</sub> | 护盾抵挡伤害（充能固定 3s），同时周期性向外爆发大范围高伤星环。 |
| **雷鸣镰刃** | <img src="docs/images/skills/scythe.png" width="32" alt="回旋镰刃" /> + <img src="docs/images/skills/chain.png" width="32" alt="连锁火花" /><br/><sub>回旋镰刃 + 连锁火花</sub> | 一次扇形掷出**三把回旋雷镰**，往返穿透敌人并在命中时触发连锁放电。 |
| **冰羽箭雨** | <img src="docs/images/skills/spread.png" width="32" alt="散射箭" /> + <img src="docs/images/skills/ice_trap.png" width="32" alt="冰晶陷阱" /><br/><sub>散射箭 + 冰晶陷阱</sub> | 每 0.9s 扇形齐射 **7 支冰箭**，命中后碎裂并减速敌人。 |
| **荆棘刃鞭** | <img src="docs/images/skills/whip.png" width="32" alt="长鞭" /> + <img src="docs/images/skills/thorns.png" width="32" alt="荆棘反击" /><br/><sub>长鞭 + 荆棘反击</sub> | 每 0.42s 挥出超大范围（185 半径）高伤荆棘鞭，且受击时自动触发 110 半径强力反伤。 |
| **赤羽爆矢** | <img src="docs/images/skills/spread.png" width="32" alt="散射箭" /> + <img src="docs/images/skills/fireball.png" width="32" alt="爆裂火球" /><br/><sub>散射箭 + 爆裂火球</sub> | 扇形齐射 **5 支爆裂火箭**，每支命中都会引发范围爆炸。 |
| **霜陨冰华** | <img src="docs/images/skills/meteor.png" width="32" alt="陨石" /> + <img src="docs/images/skills/ice_trap.png" width="32" alt="冰晶陷阱" /><br/><sub>陨石 + 冰晶陷阱</sub> | 召唤冰霜陨石砸落战场，高额范围伤害并大面积冻结减速周围敌人。 |

---

## 👾 怪潮演进与 Boss 节奏

随着生存时间推进，刷怪速度逐渐加快、怪物血量按曲线成长，新敌人分阶段加入战场：

| 时间 | 新登场敌人 / 事件 | 特性 |
| :---: | --- | --- |
| **0s** | 史莱姆 | 基础近战怪，成群逼近 |
| **10s** | 蝙蝠 | 1.6 倍高速突袭，考验走位 |
| **25s** | 游魂 | 蛇形飘动轨迹，不易被直线弹道命中 |
| **30s** | **小 Boss** | 首个首领登场；此后每次击败 Boss 间隔 30 秒，按「小 Boss → 大 Boss → 小 Boss → 森林巨像」循环 |
| **35s** | 远程法师 | 保持距离并蓄力发射弹丸（发射前有亮光预警，护盾可挡） |
| **45s** | 蓄力冲锋怪 | 原地蓄力后高速直线突进 |
| **55s** | 分裂怪 / 爆裂史莱姆 | 分裂怪死亡裂出 2 只蝙蝠；爆裂怪靠近后倒计时自爆 |
| **70s** | 石头怪 | 慢速高血量肉盾 |
| **90s** | 扇形吐弹怪 & **主题波次** | 一次发射三向扇形弹幕；每 90 秒轮换「群怪来袭 / 疾影包围 / 远程压制 / 重甲推进」主题波 |
| **110s** | 召唤巫师 | 保持距离并周期召唤小怪 |
| **145s** | 护甲虫 | 正面受击伤害减半，适合绕后或用范围技能击破 |
| **600s** | **远古守卫** | 585 秒提前预警，600 秒降临的 4 倍血量强化森林巨像，会释放多点地面落雷标记 |

---

## 🎮 操作方式

| 场景 | 电脑端（键盘 / 鼠标） | 手机网页（请横屏） |
| --- | --- | --- |
| 移动 | `WASD` / 方向键 | 左侧虚拟摇杆拖动 |
| 选技能卡 | 点击卡片 或按 `1` `2` `3` | 直接点按卡片 |
| 暂停 / 结算 | `Esc` | 右上角暂停按钮（切竖屏自动暂停） |
| 营地快捷 | `E` 出发 · `Q` 换人 · `B` 装备仓库 · `L` 本地战绩 | 直接点按界面按钮 |
| 实用开关 | `M` 静音 · `V` 切换华丽/简化特效 · `F11` 全屏 | 顶部全屏按钮（默认 30 帧轻量特效） |

<details>
<summary><b>🛠️ 本地运行、直达融合试玩与部署（开发者）</b></summary>

- **运行项目**：用 Godot 4 打开 `project.godot` 按 F5，或在目录内执行 `godot --path .`。
- **直达融合技试玩**：双击 `融合技能试玩.command`（或 `godot --path . -- --fusion-preview`），按 `1`–`9` 和 `0` 直接切换体验全部 10 种融合技，`Esc` 退出，不影响存档。
- **运行全部测试**：`tools/run_tests.sh`（共 16 项自动化测试，使用隔离 actor，不碰真实存档）。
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
