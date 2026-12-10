This page is English first, then Chinese. [跳到中文](#中文)

<p align="center">
  <img alt="X-SKILLS: They do the legwork; you decide what goes out." src="assets/banner.png" width="100%">
</p>

# X-SKILLS

**Agent skills for people who grow on X. They do the legwork; you decide what goes out.**

X-SKILLS is a pack of [Agent Skills](https://agentskills.io) for creators who post on X (Twitter). Each skill is a folder with a `SKILL.md`. Install the pack into the AI tool you already use, then start a skill with a slash command. Nothing gets posted unless you post it.

Built by **Noel Kwan**. I share pragmatic AI monetization workflows, decode early-stage AI startup models (YC & beyond), and track crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## Skills

| Skill | Command | What it does |
| :-- | :-- | :-- |
| [x-engage](skills/x-engage/) | `/x-engage @handle` | Reads your X account, finds fresh posts in your niche, and drafts replies, quotes, and a repost in your own voice. You post them by hand. |

More skills are on the way. Each one lives in its own folder under `skills/`. Click a skill's name for its full guide.

## Quick start

**What you need**

- An AI tool that can load skills: Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, Grok, and others.
- A way for that tool to read X. Grok and Grok Bot can search X on their own; other tools need an X connector or MCP. Each skill's README says exactly what it needs.

**Install every skill in the pack**

```bash
# Claude Code
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-skills@noel0kwan

# Gemini CLI
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS

# Codex, Cursor, Copilot, OpenCode, Grok Build, and more
npx skills add Noel0Kwan/X-SKILLS -g

# No Node.js? Clone and run the script
git clone https://github.com/Noel0Kwan/X-SKILLS.git
cd X-SKILLS
./install.sh            # Windows PowerShell: .\install.ps1
```

`./install.sh` copies every folder under `skills/` into `~/.agents/skills` and `~/.claude/skills`. Add `--target agents` or `--target claude` to install to one place only, or `--uninstall` to remove what it installed.

Then open a new chat and run a skill:

```text
/x-engage @yourhandle
```

**Grok Bot:** send it the repo link and ask it to install x-engage. **ChatGPT, Gemini app, and other chat apps** that cannot install skills: copy [`skills/x-engage/prompts/x-engage.md`](skills/x-engage/prompts/x-engage.md) into a new chat, then type `x-engage @yourhandle`.

## How the pack is laid out

```text
X-SKILLS/
├── README.md                 this page
├── assets/banner.png         pack banner
├── LICENSE
├── install.sh / install.ps1  install every skill
├── .claude-plugin/           Claude Code plugin + marketplace
├── gemini-extension.json     Gemini CLI extension
├── tools/                    build scripts shared by the pack
└── skills/
    └── x-engage/             one skill with everything it needs
        ├── SKILL.md          what the agent follows
        ├── README.md         guide for people
        ├── references/
        ├── prompts/          paste-in version for chat apps
        ├── assets/
        └── promo/
```

**Adding a skill:** create `skills/<name>/` with a `SKILL.md` (its frontmatter `name` must match the folder name) and a `README.md`, then add a row to the table above. The install scripts, the Claude Code plugin, the Gemini extension, and `npx skills` all pick up new folders on their own.

## Guardrails

- Skills draft. **You** post, like, follow, and repost.
- No made-up stats, quotes, or “I tried this” stories that aren't in your own material.
- A specific reply beats empty praise. A reply that reads like a bot can do more harm than staying quiet.

## License

[MIT](LICENSE) © Noel Kwan

---

<a id="中文"></a>

# X-SKILLS（中文）

**给在 X 上做内容的人用的 Agent Skills：跑腿的活交给它，发什么由你定。**

X-SKILLS 是一组 [Agent Skills](https://agentskills.io)。每个 skill 就是一个带 `SKILL.md` 的文件夹。把整个工具包装进你正在用的 AI 工具，用斜杠命令启动。它不会替你发任何东西。

作者 **Noel Kwan**：分享能落地的 AI 变现流程，拆解早期 AI 创业公司的模式（YC，以及更早的一批），并跟踪加密周期与宏观流动性。不构成投资建议。

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## 技能列表

| Skill | 命令 | 做什么 |
| :-- | :-- | :-- |
| [x-engage](skills/x-engage/) | `/x-engage @用户名` | 读你的 X 账号，找你领域里刚发出的帖，用你自己的语气起草评论、引用和转发。你挑喜欢的，自己动手发。 |

后面还会有新的 skill，每个都单独放在 `skills/` 下自己的文件夹里。点名字可以看它的完整说明。

## 快速开始

**你需要**

- 一个能加载 skill 的 AI 工具：Claude Code、Codex、Cursor、Gemini CLI、GitHub Copilot、Grok 等。
- 让这个工具能读 X。Grok 和 Grok Bot 自己就能搜 X；其他工具要接 X 的连接器或 MCP。每个 skill 的 README 里写了它具体要什么。

**一次装好整个工具包**

```bash
# Claude Code
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-skills@noel0kwan

# Gemini CLI
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS

# Codex、Cursor、Copilot、OpenCode、Grok Build 等
npx skills add Noel0Kwan/X-SKILLS -g

# 没装 Node.js：克隆后运行脚本
git clone https://github.com/Noel0Kwan/X-SKILLS.git
cd X-SKILLS
./install.sh            # Windows PowerShell：.\install.ps1
```

`./install.sh` 会把 `skills/` 下的每个文件夹装进 `~/.agents/skills` 和 `~/.claude/skills`。只装一处就加 `--target agents` 或 `--target claude`，卸载加 `--uninstall`。

然后新开一个对话，运行 skill：

```text
/x-engage @你的用户名
```

**Grok Bot：** 把仓库链接发给它，让它安装 x-engage。**ChatGPT、Gemini 网页版等装不了 skill 的聊天工具：** 把 [`skills/x-engage/prompts/x-engage.md`](skills/x-engage/prompts/x-engage.md) 的内容贴进新对话，再输入 `x-engage @你的用户名`。

## 仓库结构

```text
X-SKILLS/
├── README.md                 本页：工具包总介绍
├── assets/banner.png         工具包横幅
├── LICENSE
├── install.sh / install.ps1  一次装好全部 skill
├── .claude-plugin/           Claude Code 插件与 marketplace
├── gemini-extension.json     Gemini CLI 扩展
├── tools/                    整个工具包共用的生成脚本
└── skills/
    └── x-engage/             一个 skill，用到的东西都在里面
        ├── SKILL.md          AI 照着执行的步骤
        ├── README.md         给人看的说明
        ├── references/
        ├── prompts/          给聊天工具粘贴用的版本
        ├── assets/
        └── promo/
```
**新增 skill：** 建一个 `skills/<名字>/`，放进 `SKILL.md`（开头的 `name` 要和文件夹同名）和 `README.md`，再在上面的技能列表加一行。安装脚本、Claude Code 插件、Gemini 扩展和 `npx skills` 都会自动识别新文件夹。

## 底线

- Skill 只写草稿。**发帖、点赞、关注、转发都由你自己来。**
- 不编数据、不编引言，你的材料里没有的「我试过」也不写。
- 宁可写具体的回复，也不写空泛的夸奖。像机器人的回复，可能比不回还伤。

## 许可

[MIT](LICENSE) © Noel Kwan
