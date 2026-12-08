# Liuguang Control · Noctalia 插件

**中文** | [English](README.en.md)

把 [Liuguang（流光）](https://github.com/suluoMISS/liuguang) 动态壁纸引擎的控制端搬进
[Noctalia](https://github.com/noctalia-dev/noctalia) Shell：一个状态胶囊 + 一个五页控制台面板。

> 本项目是独立集成，不链接 Liuguang 源码，只依赖 `liuguangctl` 的命令行与 JSON 输出。
> 特别感谢 [suluoMISS/liuguang](https://github.com/suluoMISS/liuguang) 的作者与贡献者。

## 功能

- **状态胶囊**：状态点 + 当前媒体名 + 帧率；左键开面板，右键暂停/恢复
- **总览**：FPS / 已呈现帧 / 丢帧·失败遥测，媒体、解码路径、输出、运行时长；暂停·恢复、下一张、刷新
- **媒体库**：扫描 Liuguang 配置的 `[library].root`，ffmpeg 抽帧缩略图，分页网格，点击应用
- **显示器**：`liuguangctl outputs` 枚举
- **设置**：转场效果、重载配置、重新扫描
- **工坊**：Steam 创意工坊浏览（类型 / 排序 / 搜索 / 分页），订阅、取消订阅、steamcmd 下载

## 依赖

| 依赖 | 用途 |
| --- | --- |
| `liuguangctl` | 必需。Liuguang 引擎的控制端（安装见上游文档） |
| `ffmpeg` | 媒体库缩略图 |
| `python3` | 解析创意工坊页面 |
| `steamcmd` | 可选，工坊下载（订阅路径在 Steam 客户端运行时同样可用） |

## 安装

把本仓库作为 Noctalia 插件源添加，或复制到本地插件目录：

```sh
git clone https://github.com/lovesion/liuguang-noctalia-plugin
./liuguang-noctalia-plugin/install.sh --reload
```

然后：

1. `noctalia msg plugins enable lovesion/liuguang`
2. 在 **设置 → 状态栏** 添加 `Liuguang Control` 胶囊

## 工坊

- **订阅 / 取消订阅**：调用 Steam Web API（`IPublishedFileService`），需要账号自己的
  [API key](https://steamcommunity.com/dev/apikey) 填入设置 `steam_api_key`。
  - 订阅后 Steam 客户端运行时自动下载；取消订阅会同时删除本地工坊目录
- **steamcmd 下载**：首次 `steamcmd +login <账号>` 登录一次，之后插件可直接下载（token 缓存）
- 已下载条目自动识别，可一键应用

> 注意：Liuguang 只能播放视频/图片素材；工坊的 Scene / Web 类型即使下载也无法应用。

## 设置

| 键 | 默认 | 说明 |
| --- | --- | --- |
| `poll_interval` | 2 | 状态轮询间隔（秒） |
| `glyph` | `movie` | 胶囊兜底图标 |
| `show_media` / `show_fps` | true | 胶囊显示文件名 / 帧率 |
| `steamcmd_path` | `~/.local/share/steamcmd/steamcmd.sh` | steamcmd 路径 |
| `steam_user` | 空 | steamcmd 下载账号 |
| `steam_password` / `steam_guard` | 空（高级） | 可选；token 缓存后一般不需要 |
| `steam_api_key` | 空（高级） | Steam Web API key，用于订阅/退订（明文保存，可随时吊销） |

## 已知限制

- 工坊固定 30 条/页（Steam 限制）
- 工坊页面结构变化时，需要同步调整 `service.luau` 内嵌的抓取脚本
- 缩略图缓存不自动清理

## 许可证

MIT，跟随 [Liuguang](https://github.com/suluoMISS/liuguang)。见 [LICENSE](LICENSE)。

## 致谢

- [Liuguang（流光）](https://github.com/suluoMISS/liuguang) — 动态壁纸引擎与其 `liuguangctl` 控制端
- [Noctalia](https://github.com/noctalia-dev/noctalia) — 插件运行时与 Shell 框架
