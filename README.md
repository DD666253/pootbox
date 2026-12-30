# pootbox

一个用 Lua 写的安卓 **NAS 模拟器**小壳子 —— 界面上很像 NAS 控制面板，但本质是一个轻量趣味演示应用。

> 已经尽力了😭已经很像 NAS 了。

## 功能

- **Start Nas**：进入主菜单
- **About**：关于页（项目自嘲文案）
- **AllApps**：全部应用入口
- **Aterm**：极简终端，一个输入框 + Close
- **AllFiles**：FilesKt 文件视图，`usr` 入口
- **Send Poweroff**：发送关机动作

## 技术信息

| 项 | 值 |
| --- | --- |
| 语言 | Lua（AndroLua+ / `.aly` 布局） |
| 包名 | `up.pootbox` |
| 版本 | 1.0 (versionCode 1) |
| minSdk | 21 |
| targetSdk | 29 |
| 权限 | 存储读写、网络 |

## 目录结构

```
pootbox/
├── main.lua        # 入口逻辑、签名校验、页面跳转
├── manifest.json   # 应用清单
├── that.aly        # 启动页（Start Nas / About）
├── desktop.aly     # 主菜单（AllApps / Aterm / AllFiles / Send Poweroff）
├── ate.aly         # Aterm 终端页
├── files.aly       # FilesKt 文件页
└── ohno.aly        # About 关于页
```

## 安装

前往 Releases 页面下载最新的 `pootbox_1.0.apk`，在安卓设备上允许「安装未知应用」后安装即可。

> 本项目为个人独立趣味作品，不是官方 NAS 系统，也不提供真实存储/服务端功能。

## 免责声明

本仓库源码与发行包仅供学习与个人娱乐使用。应用内不内置真实的远程控制、提权或扣费功能；分发时请保留本说明。
