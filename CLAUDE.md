# claude-code-wuwa

鸣潮风格 Claude Code 本地化插件 — 共鸣者 × 漂泊者。

基于 [claude-code-zh-cn](https://github.com/taekchef/claude-code-zh-cn) 架构，将所有翻译内容以《鸣潮》(Wuthering Waves) 的世界观和文案风格进行改造。

## 项目结构

- `patch-cli.sh` — CLI 硬编码文字 patch（被 install.sh 和 session-start hook 调用）
- `cli-translations.json` — UI 翻译对照表（英文→鸣潮风格中文），patch-cli.sh 从此文件读取
- `install.sh` / `uninstall.sh` — 安装/卸载脚本
- `compute-patch-revision.sh` — patch 规则指纹计算，供 install.sh 和 session-start hook 共用
- `settings-overlay.json` — 合并到 settings.json 的设置（只含 language、spinnerTipsEnabled 等独有配置，**不含** verbs 和 tips 数据）
- `plugin/` — 插件（manifest、hooks、output-styles）
- `verbs/wuwa.json` — 鸣潮风格 spinner 动词（**唯一数据源**，213 条）
- `tips/wuwa.json` — 鸣潮风格 spinner 提示（**唯一数据源**，41 条）
- `TRANSLATION-GUIDE.md` — 翻译风格指南

## 鸣潮术语映射

| 原始概念 | 鸣潮术语 | 使用场景 |
|---------|---------|---------|
| User | 漂泊者 | 指代用户 |
| Claude | 共鸣者 | 指代 AI 助手 |
| Error | 悲鸣 | 错误信息 |
| Session | 频段链接 | 会话相关 |
| Plan Mode | 预知模式 | 计划模式 |
| Agent | 共鸣体 | 子代理 |
| File | 数据残响 | 文件操作 |
| Thinking | 调频 | 思考状态 |
| Settings | 索诺拉配置 | 设置 |
| Token | 共鸣因子 | Token |
| Context | 记忆频段 | 上下文 |
| Permission | 共鸣权限 | 权限 |

## 数据流

翻译数据**单一来源**，不允许重复维护：

- `verbs/wuwa.json` 是动词的**唯一数据源**
- `tips/wuwa.json` 是提示的**唯一数据源**
- `settings-overlay.json` **不重复存放** verbs 和 tips 数据
- `install.sh` 安装时从上述两个 JSON 文件动态读取，现场组装合并到 `~/.claude/settings.json`

**禁止**把 verbs 或 tips 的内容复制到 settings-overlay.json 里。如果要修改翻译，只改 verbs/ 或 tips/ 里的文件。

## 风格指南

- **冷峻风格（黑海岸）**：错误、警告、失败 — 简短有力，像暗主口吻
- **温暖风格（今洲）**：帮助、提示、引导 — 活力带希望感
- **科幻末世感**：状态消息 — 融合频段/共鸣/索诺拉词汇
- **混搭角色口吻**：Spinner verbs — 混合各角色个性

详细指南见 `TRANSLATION-GUIDE.md`。

## 技术要点

- patch-cli.sh 使用**内容匹配**（匹配英文原文），不依赖变量名，跨版本稳定
- 从 `cli-translations.json` 批量读取翻译，按字符串长度**降序**替换（长字符串优先，避免子串冲突）
- cli.js 里的 `…` 是真实 U+2026 字符，不是 `\u2026` 转义序列
- node -e 在 bash 单引号里，用 Unicode 转义（`\uXXXX`）写中文，避免引号嵌套问题
- Hook 等技术术语保留英文（Hook 不是"钩子"，同 API、PR）
- Windows 兼容：NTFS 上 `fs.renameSync` 先 unlink 再 rename

## 版本发布流程

1. **升版本号** — 修改 `plugin/manifest.json` 里的 `version`（语义化版本）
2. **提交** — `git commit`，提交信息带上版本号
3. **打 tag** — `git tag vX.Y.Z`
4. **推送** — `git push origin main --tags`
5. **发 Release** — `gh release create vX.Y.Z --title "vX.Y.Z" --notes "变更摘要"`
