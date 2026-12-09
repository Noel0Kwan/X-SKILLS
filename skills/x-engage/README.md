This page is English first, then Chinese. The skill works for Chinese users as well as English users.

这一页前面是英文，后面是中文。中文用户同样适用，[点这里直接跳到中文](#中文)。

<p align="center">
  <img alt="x-engage: Write the reply the author answers." src="../../assets/banner.png" width="100%">
</p>

# x-engage

**Write the reply the author answers.**

Growing on X is mostly about showing up in the right conversations. x-engage finds those conversations for you and drafts what to say.

Type `/x-engage @yourhandle` in your AI agent. It reads your account, finds fresh posts in your niche, and writes replies in your own voice. You copy the ones you like and post them yourself.

Works in Claude Code, Codex, Gemini CLI, Cursor, GitHub Copilot, Grok, ChatGPT, and other AI tools. [Find yours](#works-with).

<p align="center">
  <a href="#how-it-works"><b>How it works</b></a> ·
  <a href="#before-and-after"><b>Before and after</b></a> ·
  <a href="#why-replies"><b>Why replies</b></a> ·
  <a href="#quick-start"><b>Quick start</b></a> ·
  <a href="#faq"><b>FAQ</b></a>
</p>

## Built by

**Noel Kwan.** Sharing pragmatic AI monetization workflows, decoding early-stage AI startup models (YC & beyond), and tracking crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## How it works

1. **You type one line:** `/x-engage @yourhandle`
2. **It reads your account** and shows a short profile card: your niche, your languages, your tone, and topics you avoid. If something is unclear, it asks you first.
3. **It finds posts worth replying to.** Fresh posts in your niche from accounts a bit bigger than yours.
4. **It gives you up to 8 drafts:** 5 replies, 2 quote posts, and 1 repost. Each one is ready to copy.
5. **You post the ones you like, by hand.** The skill never posts for you.

## Before and after

The post:

> Usage-based pricing is the fairest model for SaaS.

A typical reply:

> So true, bookmarking this.

An x-engage draft:

> Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay.

The first reply gives the author nothing to say back. The second agrees, then points out something the post missed. That gives the author a reason to answer, and gives the author's readers a reason to look at your profile.

## Why replies

X decides what shows up in For You by guessing what each reader will do with a post, then adding up those guesses. Each action has a weight. A bigger weight means X values that action more.

These are X's current default weights for the most common actions:

| Action | Weight |
| :-- | --: |
| Like | 0.708 |
| Repost | 1.0 |
| **Reply** | **5.0** |
| **Quote** | **5.0** |
| Mute the author | −58.8 |

What this means for you:

- **A reply or a quote counts for much more than a like.** That is why x-engage writes replies, not likes.
- **Annoying people costs a lot.** Mute is −58.8. A reply that reads like a bot can do more harm than good.
- **Don't read it as "1 reply = 7 likes".** The weights multiply X's guess of how likely a reader is to act, not the number of actions. Replies are rarer than likes, so they get a bigger weight.

<details>
<summary><b>See the full weight table</b></summary>

| Action | Weight |
| :-- | --: |
| Like | 0.708 |
| Repost | 1.0 |
| Reply | 5.0 |
| Quote | 5.0 |
| Share in a DM | 5.0 |
| Follow the author | 4.0 |
| Copy the link to share | 20.0 |
| Extra on a reply when the two people follow each other | +15.0 |
| Not interested | −55.72 |
| Block | −31.2 |
| Mute | −58.8 |
| Report | −234.0 |

Source: X's open-source ranking code, [xai-org/x-algorithm](https://github.com/xai-org/x-algorithm/blob/main/vm-ranker/params.rs). The file says it was synced from X's live settings on December 9, 2026. X can change these at any time.

</details>

## What you get

**First, a profile card.** It reads your bio, pinned post, and recent posts, then writes down your niche, languages, tone, and topics to avoid. You can correct any of it before it searches.

**Then, up to 8 drafts.** Every post it picks passes three checks, so your reply still gets seen:

| Check | Why |
| :-- | :-- |
| The author has 10× to 100× your followers | Their readers are worth reaching, and they are still small enough to read replies |
| The post is less than 90 minutes old | X is still showing it to people |
| It has fewer than 20 replies | Yours won't get buried |

**Drafts that sound like you.** It copies your sentence length and wording from your own posts. The 5 replies each use a different approach, such as adding a fact, naming a missing case, or asking the question the post skipped. Every draft mentions something specific from the post. No hashtags. Each draft stays under 200 by X's count, where a Chinese character counts as 2.

A draft card looks like this:

```text
1. Reply
Author: @name · about 12,000 followers · 20 min ago · 6 replies
Link: https://x.com/name/status/123
Post: Usage-based pricing is the fairest model for SaaS.
Type: Agree, then the fork
Length: 96/200
Why: Fresh, few replies, and it sits on the pricing work you already post about.
Draft:
Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay.
```

Ask in English and you get English cards. Ask in Chinese and you get Chinese cards. Each draft is written in the language of the post it replies to.

## Quick start

x-engage works in almost any AI tool. Find yours below, install it, open a new chat, and type:

```text
/x-engage @yourhandle
```

If your tool uses `/` for something else, type `x-engage @yourhandle` without the slash. To change your niche, tone, or topics to avoid for one run, reply to the profile card with the change.

### Works with

| Tool | How to install |
| :-- | :-- |
| Claude Code | [Plugin](#claude-code), two commands |
| Gemini CLI | [Extension](#gemini-cli), one command |
| Codex, Cursor, GitHub Copilot, OpenCode, Grok Build | [One command](#any-agent-that-reads-skills) |
| Grok Bot | [Send it the link](#grok-bot) |
| ChatGPT, Gemini app, Claude.ai, Grok chat, and other chat apps | [Paste one prompt](#chat-apps) |

### It needs to read X

The skill only reads X: it looks up your profile, reads posts, and searches. It never needs an X API key or X Premium.

- **Grok and Grok Bot** can search X on their own, so they work without extra setup.
- **Other tools** need an X connector or MCP server that can look up users, read posts, and search.

If your tool can't read X, x-engage tells you what is missing and stops. It never makes up posts.

### Claude Code

```bash
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-engage@noel0kwan
```

### Gemini CLI

```bash
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS
```

### Any agent that reads skills

Codex, Cursor, GitHub Copilot, OpenCode, and Grok Build all read skills from the same folder, `~/.agents/skills`. One command puts x-engage there:

```bash
npx skills add Noel0Kwan/X-SKILLS -g
```

Or, without Node.js:

```bash
git clone https://github.com/Noel0Kwan/X-SKILLS.git
cd X-SKILLS
./install.sh            # Windows PowerShell: .\install.ps1
```

The script installs to `~/.agents/skills` and to `~/.claude/skills` (for Claude Code). Use `--target agents` or `--target claude` for just one, and `--uninstall` to remove it. If your tool lists x-engage twice, reinstall with one target.

### Grok Bot

Send this to your Grok Bot in a one-to-one chat:

```text
Install the x-engage skill from https://github.com/Noel0Kwan/X-SKILLS (folder skills/x-engage) as a private skill.
```

Then ask: `/x-engage @yourhandle`. Once it works, you can turn it into a routine, for example: "Every weekday at 9:00, run x-engage for @yourhandle and send me the cards."

### Chat apps

For apps that can't install skills:

1. Open [`prompts/x-engage.md`](../../prompts/x-engage.md), click **Raw**, and copy all of it.
2. Paste it as the first message of a new chat, or into your project's instructions if the app has projects.
3. Send `x-engage @yourhandle`.

Chat apps can't save files, so at the end of each run the reply lists the authors it suggested. Paste that list next time and it won't send you to the same people.

## FAQ

<details>
<summary><b>Does it post for me?</b></summary>

No. It only writes drafts. It never posts, likes, follows, or reposts. It also does not write your own original posts.

</details>

<details>
<summary><b>Could this get my account flagged?</b></summary>

The skill takes no actions on X. You post everything by hand. It also avoids spam habits: no hashtags, at most 8 drafts per run, and it skips giveaways, "reply to win" posts, rage bait, and ads. How you use your account is still up to you.

</details>

<details>
<summary><b>Why accounts 10× to 100× my size?</b></summary>

Smaller accounts don't bring you new readers. Much bigger accounts get hundreds of replies, so yours gets lost and the author never reads it. 10× to 100× is the middle ground.

</details>

<details>
<summary><b>What does it save on my computer?</b></summary>

Only a list of the authors and posts it suggested, in `~/.x-engage/<handle>.md`. Entries older than 14 days are removed. It's there so the next run doesn't send you to the same people again. Your profile card is not saved. In chat apps nothing is saved; the list is printed at the end of the reply instead.

</details>

## Files

- `skills/x-engage/SKILL.md`: the steps the agent follows
- `skills/x-engage/references/reply-types.md`: the ten reply types, each with a Chinese and an English example
- `prompts/x-engage.md`: both files above as one prompt for chat apps, built by `tools/build.py`
- `install.sh`, `install.ps1`: copy the skill into your agents' skill folders
- `.claude-plugin/`, `gemini-extension.json`: the Claude Code plugin and Gemini CLI extension

License: [MIT](LICENSE).

---

<a id="中文"></a>

# x-engage（中文）

**写出作者会回的那条回复。**

在 X 上涨粉，关键是出现在对的对话里。x-engage 帮你找到这些对话，并替你想好说什么。

在 AI 助手里输入 `/x-engage @你的用户名`。它会读你的账号，找你领域里刚发出的帖，用你自己的语气写好评论。你挑喜欢的，复制过去自己发。

支持 Claude Code、Codex、Gemini CLI、Cursor、GitHub Copilot、Grok、ChatGPT 等 AI 工具。[看看你的工具怎么装](#支持的工具)。

<p align="center">
  <a href="#它怎么用"><b>它怎么用</b></a> ·
  <a href="#改写前后"><b>改写前后</b></a> ·
  <a href="#为什么是回复"><b>为什么是回复</b></a> ·
  <a href="#快速开始"><b>快速开始</b></a> ·
  <a href="#常见问题"><b>常见问题</b></a>
</p>

## 作者

**Noel Kwan** 分享能落地的 AI 变现流程，拆解早期 AI 创业公司的模式（YC，以及更早的一批），并跟踪加密周期与宏观流动性。不构成投资建议。

> Sharing pragmatic AI monetization workflows, decoding early-stage AI startup models (YC & beyond), and tracking crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## 它怎么用

1. **你输入一句话：** `/x-engage @你的用户名`
2. **它读你的账号**，给你一张简短的人设卡：你的领域、用什么语言、什么语气、哪些话题不碰。有拿不准的地方，它会先问你。
3. **它去找值得评论的帖**：你领域里刚发出的、比你稍大一些的账号的帖。
4. **它给你最多 8 条草稿**：5 条评论、2 条引用、1 条转发，每条都能直接复制。
5. **你挑喜欢的，自己发出去。** 它从不替你发。

## 改写前后

原帖：

> 按使用量计价，是 SaaS 最公平的方式。

常见的回复：

> 太准了，这篇我存下来。

x-engage 的草稿：

> 按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。

第一条回复，作者没什么可回的。第二条先认同，再点出原帖漏掉的一点。作者有理由回你，他的读者也有理由点进你的主页。

## 为什么是回复

X 决定把什么推给你，靠的是猜：猜每个读者看到这条帖会做什么，再把这些猜测加起来打分。每种动作有一个权重，权重越大，X 越看重这个动作。

下面是 X 当前对几种常见动作的默认权重：

| 动作 | 权重 |
| :-- | --: |
| 点赞 | 0.708 |
| 转发 | 1.0 |
| **回复** | **5.0** |
| **引用** | **5.0** |
| 静音作者 | −58.8 |

这对你意味着：

- **一条回复或引用，比点赞重得多。** 所以 x-engage 帮你写回复，而不是去点赞。
- **惹人烦的代价很大。** 静音是 −58.8。一条像机器人写的回复，坏处可能比好处还多。
- **不要读成「1 条回复 = 7 个赞」。** 权重乘的是「这个读者有多大可能这么做」的猜测，不是次数。回复比点赞少见，所以权重给得大。

<details>
<summary><b>查看完整权重表</b></summary>

| 动作 | 权重 |
| :-- | --: |
| 点赞 | 0.708 |
| 转发 | 1.0 |
| 回复 | 5.0 |
| 引用 | 5.0 |
| 私信分享 | 5.0 |
| 关注作者 | 4.0 |
| 复制链接去分享 | 20.0 |
| 互相关注的两个人之间的回复，额外再加 | +15.0 |
| 不感兴趣 | −55.72 |
| 拉黑 | −31.2 |
| 静音 | −58.8 |
| 举报 | −234.0 |

来源：X 开源的排序代码 [xai-org/x-algorithm](https://github.com/xai-org/x-algorithm/blob/main/vm-ranker/params.rs)。文件里写明是 2026 年 12 月 9 日从 X 线上设置同步下来的。X 随时可能调整。

</details>

## 你会拿到什么

**先是一张人设卡。** 它读你的简介、置顶和近期的帖，写下你的领域、语言、语气和不碰的话题。开始找帖之前，你可以改其中任何一项。

**然后是最多 8 条草稿。** 每条帖都要过三道关，保证你的回复还能被人看到：

| 条件 | 原因 |
| :-- | :-- |
| 作者粉丝是你的 10 到 100 倍 | 他的读者值得触达，账号又没大到不看回复 |
| 帖子发出不到 90 分钟 | X 还在把它推给别人 |
| 回复少于 20 条 | 你的回复不会被埋掉 |

**草稿像你自己写的。** 它照着你平时发帖的句子长短和用词来写。5 条评论用的写法各不相同，比如补一个事实、补一个反例、问一个原帖没回答的问题。每条草稿都会提到原帖里的具体内容。不加话题标签。每条都控制在 X 计数的 200 以内（一个汉字算 2）。

一张草稿卡长这样：

```text
1. 评论
作者：@name · 粉丝约 12000 · 20 分钟前 · 6 条回复
链接：https://x.com/name/status/123
原帖：按使用量计价，是 SaaS 最公平的方式。
写法：先同意再分歧
字数：68/200
为什么：刚发出，回复还少，正好是你常写的定价话题。
草稿：
按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。
```

你用中文问，卡片就是中文；用英文问，卡片就是英文。每条草稿都跟原帖用同一种语言。

## 快速开始

x-engage 几乎能在所有 AI 工具里用。在下面找到你用的工具，装好，新开一个对话，输入：

```text
/x-engage @你的用户名
```

如果你的工具把 `/` 用作别的功能，就去掉斜杠，输入 `x-engage @你的用户名`。想在这一次改领域、语气或不碰的话题，直接在人设卡下面回复要改的内容就行。

### 支持的工具

| 工具 | 怎么装 |
| :-- | :-- |
| Claude Code | [插件](#claude-code-1)，两条命令 |
| Gemini CLI | [扩展](#gemini-cli-1)，一条命令 |
| Codex、Cursor、GitHub Copilot、OpenCode、Grok Build | [一条命令](#支持-skill-的其他工具) |
| Grok Bot | [把链接发给它](#grok-bot-1) |
| ChatGPT、Gemini 网页版、Claude.ai、Grok 聊天，以及其他聊天工具 | [粘贴一段提示词](#聊天工具) |

### 它需要能读 X

这个 skill 只读 X：查你的主页、读帖子、搜索。不需要 X API key，也不需要 X Premium。

- **Grok 和 Grok Bot** 自己就能搜 X，装好就能用。
- **其他工具**需要接上一个能查用户、读帖子、搜索的 X 连接器或 MCP。

工具读不了 X 时，x-engage 会告诉你缺什么，然后停下。它不会编造帖子。

### Claude Code

```bash
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-engage@noel0kwan
```

### Gemini CLI

```bash
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS
```

### 支持 skill 的其他工具

Codex、Cursor、GitHub Copilot、OpenCode 和 Grok Build 都从同一个文件夹 `~/.agents/skills` 读取 skill。一条命令就能装进去：

```bash
npx skills add Noel0Kwan/X-SKILLS -g
```

没装 Node.js 的话：

```bash
git clone https://github.com/Noel0Kwan/X-SKILLS.git
cd X-SKILLS
./install.sh            # Windows PowerShell：.\install.ps1
```

脚本会同时装进 `~/.agents/skills` 和 `~/.claude/skills`（给 Claude Code 用）。只想装一处，就加 `--target agents` 或 `--target claude`；要卸载，加 `--uninstall`。如果你的工具里 x-engage 出现了两次，就只装一处。

### Grok Bot

在和 Grok Bot 的一对一对话里发这句：

```text
Install the x-engage skill from https://github.com/Noel0Kwan/X-SKILLS (folder skills/x-engage) as a private skill.
```

然后输入 `/x-engage @你的用户名`。跑通之后，可以把它设成定时任务，比如：「每个工作日 9 点，帮 @你的用户名 跑一次 x-engage，把卡片发给我。」

### 聊天工具

不能装 skill 的聊天工具：

1. 打开 [`prompts/x-engage.md`](../../prompts/x-engage.md)，点 **Raw**，全选复制。
2. 粘贴成新对话的第一条消息；如果工具有「项目」，也可以贴进项目的说明里。
3. 发送 `x-engage @你的用户名`。

聊天工具存不了文件，所以每次运行结束时，回复里会列出这次推荐过的作者。下次把这段贴回去，它就不会把你带到同一批人那里。

## 常见问题

<details>
<summary><b>它会替我发帖吗？</b></summary>

不会。它只写草稿，从不发帖、点赞、关注或转发，也不写你自己的原创帖。

</details>

<details>
<summary><b>会不会让我的账号被限流？</b></summary>

这个 skill 不在 X 上做任何操作，所有内容都由你亲手发。它也避开常见的垃圾号习惯：不加话题标签，一次最多 8 条，跳过抽奖、「回复即参与」、引战和纯广告帖。账号怎么用，最终还是由你决定。

</details>

<details>
<summary><b>为什么要找粉丝是我 10 到 100 倍的账号？</b></summary>

比你小的账号带不来新读者。大太多的账号每条有几百条回复，你的会被淹没，作者也看不到。10 到 100 倍是中间那一档。

</details>

<details>
<summary><b>它会在我电脑上存什么？</b></summary>

只存它推荐过的作者和帖子，放在 `~/.x-engage/<用户名>.md`，超过 14 天的会删掉。这样下次不会把你带到同一批人那里。人设卡不保存。在聊天工具里什么都不存，这份名单会直接列在回复最后。

</details>

## 文件

- `skills/x-engage/SKILL.md`：助手执行的步骤
- `skills/x-engage/references/reply-types.md`：十种回复写法，每种都有中文和英文例子
- `prompts/x-engage.md`：把上面两个文件合成一段，给聊天工具用，由 `tools/build.py` 生成
- `install.sh`、`install.ps1`：把 skill 复制到各个工具的 skill 文件夹
- `.claude-plugin/`、`gemini-extension.json`：Claude Code 插件和 Gemini CLI 扩展

许可见 [MIT](LICENSE)。
