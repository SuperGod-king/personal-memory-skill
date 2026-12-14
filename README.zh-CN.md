# Personal Memory Skill（个人记忆技能）

这是一个用于 Codex 的本地记忆 Skill：只有你明确要求“记住”时才保存信息；支持列出、搜索、修改和删除；回答问题时仅在记忆与当前请求相关时使用。

## 安装

在 PowerShell 中进入项目目录并运行：

```powershell
.\install.ps1
```

脚本会把 Skill 安装到 `%USERPROFILE%\.codex\skills\personal-memory\SKILL.md`，并在 `%USERPROFILE%\.codex\AGENTS.md` 中添加全局规则，让 Codex 在每次对话或任务开始时读取本机记忆文件。脚本会保留已有的 `AGENTS.md` 内容，并避免重复添加规则。建议新开一个 Codex 对话使设置生效。

记忆文件默认位置：

```text
%LOCALAPPDATA%\PersonalMemory\memory.md
```

## 使用示例

- `记住：我喜欢简洁的回答。`
- `列出我的记忆。`
- `查一下我记录过的出行偏好。`
- `把我的回答语言偏好改成中文。`
- `忘掉我关于某某的记忆。`

只记录你明确要求保存的内容，不会自动收集对话中的个人信息。若文件不可访问，Codex 应说明未能读取或更新，不应声称已完成。无关记忆不会用于当前回答。

## 隐私与安全

个人记忆文件保存在项目目录之外，不应提交到 GitHub。仓库中不包含你的记忆内容、API Key 或访问令牌。`.gitignore` 也忽略常见密钥文件、个人记忆文件和本地配置文件。上传前仍应检查 Git 暂存内容和目标仓库的可见性。

本机全局规则仅适用于能读取 `%USERPROFILE%\.codex\AGENTS.md` 并访问同一台设备上记忆文件的 Codex 会话；不会自动同步到其他设备或其他聊天产品。
