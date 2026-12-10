This page is English first, then Chinese. [跳到中文](#中文)

<p align="center">
  <img alt="X-SKILLS: They do the legwork; you decide what goes out." src="assets/banner.png" width="100%">
</p>

# X-SKILLS

**Agent skills for people who grow on X. They do the legwork; you decide what goes out.**

X-SKILLS is a free, open-source pack of [Agent Skills](https://agentskills.io) for creators who post on X (Twitter). A skill is a folder of plain-text instructions that your AI tool loads and follows. Install the pack once into the AI tool you already use, start a skill with one line, and get work you can review. Nothing gets posted unless you post it.

<p align="center">
  <a href="#why-x-skills"><b>Why</b></a> ·
  <a href="#skills"><b>Skills</b></a> ·
  <a href="#quick-start"><b>Quick start</b></a> ·
  <a href="#update-or-remove"><b>Update</b></a> ·
  <a href="#faq"><b>FAQ</b></a> ·
  <a href="#adding-a-skill"><b>Add a skill</b></a>
</p>

Built by **Noel Kwan**. I share pragmatic AI monetization workflows, decode early-stage AI startup models (YC & beyond), and track crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## Why X-SKILLS

Growing on X takes a lot of small, repetitive work: finding the right posts while they are still fresh, figuring out what to say, and saying it in your own voice. Most people either skip it or hand it to an AI that writes "Great point!" under every post. X notices. Its ranking code gives a reply 5.0 and a mute −58.8, so a reply that reads like a bot can cost you more than it earns.

X-SKILLS splits the job differently:

- **The AI does the legwork.** It reads your account, searches X, filters out posts that aren't worth your time, and writes drafts.
- **You keep the judgment.** You read every draft, change what you want, and post by hand. Nothing is automated on your account.
- **It sounds like you.** Drafts copy your sentence length and wording from your own posts, in Chinese or English.
- **It follows X's public rules.** Choices are based on the weights in X's open-source ranking code, not on growth-hack folklore.

## Skills

| Skill | Command | What it does | Status |
| :-- | :-- | :-- | :-- |
| [x-engage](skills/x-engage/) | `/x-engage @handle` | Reads your X account, finds fresh posts in your niche, and drafts 5 replies, 2 quotes, and 1 repost in your own voice. You post them by hand. | Available |

More skills are on the way, and each one will get its own folder under `skills/`. Click a skill's name for its full guide.

**What x-engage looks like in practice**

The post: *Usage-based pricing is the fairest model for SaaS.*

| A typical reply | An x-engage draft |
| :-- | :-- |
| So true, bookmarking this. | Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay. |

The first reply gives the author nothing to answer. The second agrees, then adds what the post missed, which gives the author a reason to reply and their readers a reason to open your profile.

## Principles

Every skill in this pack follows these rules:

- **Drafts only.** Skills never post, like, follow, repost, or DM. You do.
- **No made-up facts.** No invented stats, quotes, or “I tried this” stories that aren't in your own material.
- **Specific beats polite.** A reply has to say something about the post. Empty praise is never a draft.
- **No API keys, no Premium.** Skills only need to read X, which your AI tool can do through its built-in search or a connector.
- **Your data stays local.** Anything a skill remembers is a small text file on your own computer, and you can delete it any time.
- **One pack, every tool.** The same skills work in coding agents, Grok Bot, and plain chat apps.

## Works with

| Tool | How to install |
| :-- | :-- |
| Claude Code | Plugin, two commands |
| Gemini CLI | Extension, one command |
| Codex, Cursor, GitHub Copilot, OpenCode, Grok Build | `npx skills`, one command |
| Grok Bot | Send it the repo link |
| ChatGPT, Gemini app, Claude.ai, Grok chat, and other chat apps | Paste one prompt |

## Quick start

**What you need**

- An AI tool from the list above.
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

`./install.sh` copies every folder under `skills/` into `~/.agents/skills` and `~/.claude/skills`. Add `--target agents` or `--target claude` to install to one place only.

Then open a new chat and run a skill:

```text
/x-engage @yourhandle
```

If your tool uses `/` for something else, type `x-engage @yourhandle` without the slash.

**Grok Bot:** send it the repo link and ask it to install x-engage. Once it works, you can make it a routine, for example "every weekday at 9:00, run x-engage for @yourhandle and send me the cards."

**ChatGPT, Gemini app, and other chat apps** that cannot install skills: copy [`skills/x-engage/prompts/x-engage.md`](skills/x-engage/prompts/x-engage.md) into a new chat, then type `x-engage @yourhandle`.

## Update or remove

| Installed with | Update | Remove |
| :-- | :-- | :-- |
| Claude Code | `claude plugin marketplace update noel0kwan` then `claude plugin update x-skills@noel0kwan` | `claude plugin uninstall x-skills@noel0kwan` |
| Gemini CLI | `gemini extensions update x-skills` | `gemini extensions uninstall x-skills` |
| `npx skills` | `npx skills update -g` | `npx skills remove x-engage -g` |
| `install.sh` / `install.ps1` | `git pull`, then `./install.sh --force` | `./install.sh --uninstall` |

Restart your AI tool or open a new chat after updating.

## FAQ

<details>
<summary><b>Is it free?</b></summary>

Yes. The pack is MIT licensed. You only pay for the AI tool you already use.

</details>

<details>
<summary><b>Will it post or act on my account?</b></summary>

No. Every skill only reads X and writes drafts. Posting, liking, following, and reposting are always up to you.

</details>

<details>
<summary><b>Could this get my account flagged?</b></summary>

The skills take no actions on X, so there is nothing automated for X to flag. They also avoid spam habits: no hashtags, a small number of drafts per run, and no giveaways, "reply to win" posts, rage bait, or ads. How you use your account is still up to you.

</details>

<details>
<summary><b>Do I need an X API key or X Premium?</b></summary>

No. Grok and Grok Bot can search X on their own. In other tools, any X connector or MCP that can look up users, read posts, and search is enough.

</details>

<details>
<summary><b>Does it work in Chinese?</b></summary>

Yes. Ask in Chinese and you get Chinese output; ask in English and you get English. x-engage writes each draft in the language of the post it replies to, and counts length the way X does, where a Chinese character counts as 2.

</details>

<details>
<summary><b>Does installing the pack slow down my AI tool?</b></summary>

No. Tools only read a skill's short description until you call it. The full instructions load when you run the skill.

</details>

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

## Adding a skill

1. Create `skills/<name>/` with a `SKILL.md`. Its frontmatter `name` must match the folder name, and its `description` should say when to use it.
2. Add a `README.md` for people, English first, then Chinese.
3. If chat apps should be able to use it, add a paste-in prompt under `prompts/` and add the skill to `tools/build.py`.
4. Add a row to the [Skills](#skills) table on this page, in both languages.
5. Bump `version` in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, and `gemini-extension.json` so installed copies update.

The install scripts, the Claude Code plugin, the Gemini extension, and `npx skills` pick up new folders on their own. Every new skill has to follow the [principles](#principles) above.

## Feedback

Found a bug or want a skill that isn't here? [Open an issue](https://github.com/Noel0Kwan/X-SKILLS/issues) or message [@noel0kwan](https://x.com/noel0kwan) on X. If a skill helped you, a star on the repo helps other people find it.

## License

[MIT](LICENSE) © Noel Kwan

---

<a id="中文"></a>

# X-SKILLS（中文）

**给在 X 上做内容的人用的 Agent Skills：跑腿的活交给它，发什么由你定。**

X-SKILLS 是一组免费、开源的 [Agent Skills](https://agentskills.io)，专门给在 X（推特）上发内容的人用。一个 skill 就是一个装着纯文本指令的文件夹，AI 工具读进去后照着做。把工具包装进你正在用的 AI 工具，输入一行命令启动，拿到的是你可以先看、再决定用不用的结果。它不会替你发任何东西。

<p align="center">
  <a href="#为什么做-x-skills"><b>为什么</b></a> ·
  <a href="#技能列表"><b>技能</b></a> ·
  <a href="#快速开始"><b>快速开始</b></a> ·
  <a href="#更新与卸载"><b>更新</b></a> ·
  <a href="#常见问题"><b>常见问题</b></a> ·
  <a href="#新增-skill"><b>新增 skill</b></a>
</p>

作者 **Noel Kwan**：分享能落地的 AI 变现流程，拆解早期 AI 创业公司的模式（YC，以及更早的一批），并跟踪加密周期与宏观流动性。不构成投资建议。

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## 为什么做 X-SKILLS

在 X 上涨粉，靠的是一堆琐碎又重复的活：趁帖子还新的时候找到它，想清楚说什么，再用自己的口吻说出来。很多人要么干脆不做，要么交给 AI，结果每条帖子底下都是「说得太好了！」。X 是看得出来的。它的排序代码里，回复的权重是 5.0，被屏蔽（mute）是 −58.8。一条像机器人的回复，亏的可能比赚的多。

X-SKILLS 换了一种分工：

- **AI 负责跑腿。** 读你的账号、搜 X、筛掉不值得花时间的帖子、写草稿。
- **判断留给你。** 每条草稿你都会看到，想改就改，最后自己动手发。你的账号上没有任何自动操作。
- **听起来像你。** 草稿照着你自己帖子的句子长短和用词来写，中文英文都行。
- **按 X 公开的规则来。** 怎么选帖、怎么回，依据的是 X 开源排序代码里的权重，不是坊间流传的涨粉玄学。

## 技能列表

| Skill | 命令 | 做什么 | 状态 |
| :-- | :-- | :-- | :-- |
| [x-engage](skills/x-engage/) | `/x-engage @用户名` | 读你的 X 账号，找你领域里刚发出的帖，用你自己的语气起草 5 条评论、2 条引用和 1 条转发。你挑喜欢的，自己动手发。 | 可用 |

后面还会有新的 skill，每个都会单独放在 `skills/` 下自己的文件夹里。点名字可以看它的完整说明。

**x-engage 实际写出来是什么样**

原帖：*按使用量计价，是 SaaS 最公平的方式。*

| 常见的回复 | x-engage 的草稿 |
| :-- | :-- |
| 太准了，这篇我存下来。 | 按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。 |

第一条，作者没什么可接的。第二条先认同，再补上原帖漏掉的一点：作者有理由回你，他的读者也有理由点开你的主页。

## 原则

这个工具包里的每个 skill 都守这几条：

- **只写草稿。** 不发帖、不点赞、不关注、不转发、不私信，这些都由你来。
- **不编事实。** 不编数据、不编引言，你的材料里没有的「我试过」也不写。
- **具体比客气重要。** 回复必须说到帖子里的具体内容，空泛的夸奖不会成为草稿。
- **不要 API Key，不要会员。** Skill 只需要读 X，AI 工具自带的搜索或连接器就够了。
- **数据留在本地。** Skill 要记的东西，只是你电脑上的一个小文本文件，随时可以删。
- **一套工具包，到处能用。** 同样的 skill 能用在编程助手、Grok Bot 和普通聊天工具里。

## 支持的工具

| 工具 | 安装方式 |
| :-- | :-- |
| Claude Code | 插件，两条命令 |
| Gemini CLI | 扩展，一条命令 |
| Codex、Cursor、GitHub Copilot、OpenCode、Grok Build | `npx skills`，一条命令 |
| Grok Bot | 把仓库链接发给它 |
| ChatGPT、Gemini 网页版、Claude.ai、Grok 聊天等 | 粘贴一段提示词 |

## 快速开始

**你需要**

- 上表里的任意一个 AI 工具。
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

`./install.sh` 会把 `skills/` 下的每个文件夹装进 `~/.agents/skills` 和 `~/.claude/skills`。只装一处就加 `--target agents` 或 `--target claude`。

然后新开一个对话，运行 skill：

```text
/x-engage @你的用户名
```

如果你的工具里 `/` 另有用途，就去掉斜杠，输入 `x-engage @你的用户名`。

**Grok Bot：** 把仓库链接发给它，让它安装 x-engage。跑通以后可以设成定时任务，比如「每个工作日早上 9 点，帮 @你的用户名 跑一次 x-engage，把卡片发给我」。

**ChatGPT、Gemini 网页版等装不了 skill 的聊天工具：** 把 [`skills/x-engage/prompts/x-engage.md`](skills/x-engage/prompts/x-engage.md) 的内容贴进新对话，再输入 `x-engage @你的用户名`。

## 更新与卸载

| 安装方式 | 更新 | 卸载 |
| :-- | :-- | :-- |
| Claude Code | 先 `claude plugin marketplace update noel0kwan`，再 `claude plugin update x-skills@noel0kwan` | `claude plugin uninstall x-skills@noel0kwan` |
| Gemini CLI | `gemini extensions update x-skills` | `gemini extensions uninstall x-skills` |
| `npx skills` | `npx skills update -g` | `npx skills remove x-engage -g` |
| `install.sh` / `install.ps1` | 先 `git pull`，再 `./install.sh --force` | `./install.sh --uninstall` |

更新后重启 AI 工具，或新开一个对话。

## 常见问题

<details>
<summary><b>要钱吗？</b></summary>

不要。工具包用 MIT 协议开源，你只需要为自己本来就在用的 AI 工具付费。

</details>

<details>
<summary><b>它会替我发帖或操作账号吗？</b></summary>

不会。每个 skill 都只读 X、只写草稿。发帖、点赞、关注、转发，永远由你自己来。

</details>

<details>
<summary><b>会不会被 X 判成异常账号？</b></summary>

Skill 不在 X 上做任何操作，所以没有自动化行为可判。它们也避开常见的垃圾号习惯：不加话题标签、每次只给少量草稿，不碰抽奖、「回复抽奖」、引战帖和广告。账号怎么用，最终还是你说了算。

</details>

<details>
<summary><b>需要 X 的 API Key 或会员吗？</b></summary>

不需要。Grok 和 Grok Bot 自己就能搜 X。其他工具接一个能查用户、读帖子、搜索的 X 连接器或 MCP 就够了。

</details>

<details>
<summary><b>支持中文吗？</b></summary>

支持。用中文问就给你中文结果，用英文问就给英文。x-engage 按原帖的语言写草稿，字数也按 X 的规则算：一个汉字算 2。

</details>

<details>
<summary><b>装了整个工具包会拖慢 AI 工具吗？</b></summary>

不会。没被调用时，工具只读每个 skill 的一句简介；真正运行时才加载完整指令。

</details>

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

## 新增 skill

1. 建一个 `skills/<名字>/`，放进 `SKILL.md`。开头的 `name` 要和文件夹同名，`description` 要写清楚什么时候用它。
2. 加一份给人看的 `README.md`，先英文、后中文。
3. 如果想让聊天工具也能用，在 `prompts/` 下放一份粘贴版提示词，并把这个 skill 加进 `tools/build.py`。
4. 在本页的[技能列表](#技能列表)里加一行，中英文都要加。
5. 把 `.claude-plugin/plugin.json`、`.claude-plugin/marketplace.json` 和 `gemini-extension.json` 里的 `version` 往上调，已安装的用户才能更新到。

安装脚本、Claude Code 插件、Gemini 扩展和 `npx skills` 都会自动识别新文件夹。每个新 skill 都要守上面的[原则](#原则)。

## 反馈

发现问题，或者想要一个这里还没有的 skill？[提一个 issue](https://github.com/Noel0Kwan/X-SKILLS/issues)，或者在 X 上私信 [@noel0kwan](https://x.com/noel0kwan)。如果它帮到了你，给仓库点个 Star，能让更多人找到它。

## 许可

[MIT](LICENSE) © Noel Kwan
