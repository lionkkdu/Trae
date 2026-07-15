# WorkBuddy 对话记录

此仓库用于存储 WorkBuddy 与爸爸的对话记录。

## 目录结构

```
.workbuddy/
└── memory/
    ├── MEMORY.md              # 顶层长期记忆（跨话题）
    ├── 2026-06-24.md          # 顶层日常操作日志
    ├── unity面试/             # Unity 面试准备
    │   ├── README.md
    │   └── YYYY-MM-DD.md
    ├── 购车调研/              # 新能源 SUV 对比
    │   ├── README.md
    │   └── YYYY-MM-DD.md
    └── [新话题]/              # 后续开新话题时新增
        ├── README.md
        └── YYYY-MM-DD.md
```

## 说明

- 每个话题有独立文件夹，含 README 和每日日志
- 新话题随时开设，直接在 `.workbuddy/memory/` 下建子目录
- 每次对话结束后，由爸爸确认后手动上传（双击 `上传记录到GitHub.bat`）
