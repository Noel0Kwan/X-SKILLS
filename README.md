This page is English first, then Chinese.

这一页前面是英文，后面是中文。[点这里跳到中文](#中文)。

# X-SKILLS

**Agent skills for growing on X without sounding like a bot.**

X-SKILLS is a pack of [Agent Skills](https://agentskills.io) for creators who post on X (Twitter). Each skill is a folder with a `SKILL.md`. You install it into the AI tool you already use, then start it with a slash command. Nothing posts without your yes.

Built by **Noel Kwan**.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## Skills

| Skill | Command | What it does |
| :-- | :-- | :-- |
| [x-engage](skills/x-engage/) | `/x-engage @handle` | Reads your X account, finds fresh posts in your niche, and drafts replies, quotes, and a repost in your own voice. You post them by hand. |

More skills will land in `skills/` over time. Each one keeps its own README, references, and assets inside its folder.

## Quick start

**What you need**

- An AI agent that can load skills (Claude Code, Codex, Cursor, Gemini CLI, Copilot, Grok, and others).
- A way for that agent to read X, except on Grok / Grok Bot, which can search X on their own.

**Install every skill in this pack**

```bash
# Claude Code
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-skills@noel0kwan

# Gemini CLI
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS

# Codex, Cursor, Copilot, OpenCode, Grok Build, …
npx skills add Noel0Kwan/X-SKILLS -g

# Or without Node.js
git clone https://github.com/Noel0Kwan/X-SKILLS.git
cd X-SKILLS
./install.sh            # Windows PowerShell: .\install.ps1
```

`./install.sh` copies every folder under `skills/` into `~/.agents/skills` and `~/.claude/skills`. Use `--target agents` or `--target claude` for one location, and `--uninstall` to remove what it installed.

Then open a new chat and run the skill you want, for example:

```text
/x-engage @yourhandle
```

Chat apps that cannot install skills: open that skill's `prompts/` file (if it has one), paste it into a new chat, and send the same command without relying on a slash menu.

## How the pack is laid out

```text
X-SKILLS/
├── README.md                 this page
├── LICENSE
├── install.sh / install.ps1  install every skill
├── .claude-plugin/           Claude Code plugin + marketplace
├── gemini-extension.json     Gemini CLI extension
├── tools/                    shared build scripts
└── skills/
    └── x-engage/             one skill, self-contained
        ├── SKILL.md
        ├── README.md
        ├── references/
        ├── assets/
        ├── prompts/
        └── promo/
```

## Guardrails

- Skills draft. **You** post, like, follow, or repost.
- No invented stats, quotes, or “I tried this” stories that are not in your materials.
- Prefer specific replies over empty praise. A reply that reads like a bot can hurt more than silence.

## License

[MIT](LICENSE) © Noel Kwan

---

<a id="中文"></a>

# X-SKILLS（中文）

**给 X 创作者用的 Agent Skills：帮你涨得更稳，又不像机器人。**

X-SKILLS 是一组 [Agent Skills](https://agentskills.io)。每个 skill 是一个带 `SKILL.md` 的文件夹。装进你正在用的 AI 工具里，用斜杠命令启动。发不发、赞不赞，都由你自己决定。

作者：**Noel Kwan**。

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## 技能列表

| Skill | 命令 | 做什么 |
| :-- | :-- | :-- |
| [x-engage](skills/x-engage/) | `/x-engage @用户名` | 读你的 X 账号，找你领域里刚发出的帖，用你自己的语气起草评论、引用和转发。你挑喜欢的亲手发。 |

以后还会有别的 skill，都会放在 `skills/` 下面。每个 skill 自己带 README、参考材料和资源文件，互不挤在仓库根目录。

## 快速开始

**你需要**

- 一个能加载 skill 的 AI 助手（Claude Code、Codex、Cursor、Gemini CLI、Copilot、Grok 等）。
- 让助手能读 X；Grok / Grok Bot 自己就能搜 X，可以不另接。

**一次性安装这个仓库里的全部 skill**

```bash
# Claude Code
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-skills@noel0kwan

# Gemini CLI
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS

# Codex、Cursor、Copilot、OpenCode、Grok Build 等
npx skills add Noel0Kwan/X-SKILLS -g

# 没有 Node.js 时
git clone https://github.com/Noel0Kwan/X-SKILLS.git
cd X-SKILLS
./install.sh            # Windows PowerShell：.\install.ps1
```

`./install.sh` 会把 `skills/` 下的每个文件夹装进 `~/.agents/skills` 和 `~/.claude/skills`。只想装一处就加 `--target agents` 或 `--target claude`；卸载加 `--uninstall`。

然后新开对话，运行你要的 skill，例如：

```text
/x-engage @你的用户名
```

不能装 skill 的聊天工具：打开对应 skill 目录里的 `prompts/` 文件（如果有），贴进新对话，再发送同样的命令。

## 仓库怎么摆

```text
X-SKILLS/
├── README.md                 本页：工具包总介绍
├── LICENSE
├── install.sh / install.ps1  一次性安装全部 skill
├── .claude-plugin/           Claude Code 插件与 marketplace
├── gemini-extension.json     Gemini CLI 扩展
├── tools/                    共用的生成脚本
└── skills/
    └── x-engage/             单个 skill，自带说明和资源
        ├── SKILL.md
        ├── README.md
        ├── references/
        ├── assets/
        ├── prompts/
        └── promo/
```

## 底线

- Skill 只写草稿。**发帖、点赞、关注、转发都由你来。**
- 不编造数据、引言，也不写材料里没有的「我试过」。
- 宁写具体回复，不写空泛夸奖。像机器人的回复，坏处可能比不回还大。

## 许可

[MIT](LICENSE) © Noel Kwan
