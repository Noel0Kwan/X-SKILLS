This page is English first, then Chinese. The skill is for Chinese users as well as English users.

这一页前面是英文，后面是中文。中文用户同样适用。

<p align="center">
  <img alt="x-engage: show up where your readers already are" src="assets/banner.png" width="100%">
</p>

# x-engage

On X, a post travels with the replies under it. A reply that adds a specific point can keep that conversation in front of more readers, and it puts the person who wrote it in the same room. A reply that only restates the post, then closes on “so true” or “bookmarking this”, gets skipped. The account behind it stays unseen.

**x-engage** drafts the kind of reply X actually weighs. It reads your account, finds posts in your niche that still have room, and writes the reply, the quote, and the repost in your voice. You paste them yourself.

## Built by

**Noel Kwan.** Sharing pragmatic AI monetization workflows, decoding early-stage AI startup models (YC & beyond), and tracking crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## What one run gives you

| The opening | Your voice | A specific last line |
| --- | --- | --- |
| Same niche. The author is about 10× to 100× your size, the post is under 90 minutes old, and it has fewer than 20 replies. | It reads your bio and recent posts first, then gives 5 replies, 2 quote captions, and 1 plain repost. | The last line names a number, a name, a condition, or a disagreement from that post. |

Ask in English and the card is English. Ask in Chinese and the card is Chinese. A Chinese post gets a Chinese draft. An English post gets an English draft.

## Install

From the root of the X-SKILLS repository:

```bash
mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage
```

Start a new chat after installing. The chat needs a read-only X connection.

## Start

```text
/x-engage @yourhandle
```

`/x-engage` starts a run. Put your handle in the same message.

## What stays in your hands

You post the copy yourself. The skill does not post, like, follow, or repost, and it does not write your original posts.

## Log

Suggested authors and posts are written to `~/.x-engage/<handle>.md` on your computer and kept for 14 days, so the next run does not repeat them. The profile is not saved.

## Files

- `x-engage/SKILL.md`: the steps for a run
- `x-engage/references/reply-types.md`: the ten draft shapes, read only while drafting, with one Chinese and one English example each

License: [MIT](LICENSE).

# x-engage

在 X 上，一条帖能走多远，要看它下面的回复。补上一个具体观点的回复，能让这场对话继续出现在更多读者面前，也能让写回复的人进入同一间屋子。只把对方的结论再说一遍，再以「太准了」或 “bookmarking this” 收尾的，会被滑过去。账号还是没有露出。

**x-engage** 起草的，就是 X 真正加权的那种回复。它先读你的账号，再在你的赛道里找还有空位的帖，用你的语气写评论、引用和转发。文案由你自己贴。

## 作者

**Noel Kwan** 分享能落地的 AI 变现流程，拆解早期 AI 创业公司的模式（YC，以及更早的一批），并跟踪加密周期与宏观流动性。不构成投资建议。

> Sharing pragmatic AI monetization workflows, decoding early-stage AI startup models (YC & beyond), and tracking crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## 一次运行会给你什么

| 还有空位的帖 | 你的语气 | 最后落到具体的一点 |
| --- | --- | --- |
| 同赛道。作者大约是你的 10 到 100 倍，帖子在 90 分钟内，回复少于 20。 | 先读简介和近帖，再给 5 条评论、2 条引用、1 条纯转发。 | 最后一下写出这条帖里的数字、名字、条件或分歧。 |

你用英文提问，人设卡就是英文。你用中文提问，人设卡就是中文。中文帖写中文草稿，英文帖写英文草稿。

## 安装

在 X-SKILLS 仓库的根目录执行：

```bash
mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage
```

装好后新开一轮对话。对话需要已经接上 X 的只读能力。

## 开始

```text
/x-engage @你的用户名
```

用 `/x-engage` 启动。同一句里写上用户名。

## 发布留在你手里

文案由你自己贴到 X 上。这个 skill 不代发、不点赞、不关注、不转发，也不写你的原创帖。

## 记录

建议过的作者和帖子写在你电脑上的 `~/.x-engage/<用户名>.md`，保留 14 天，避免连续推荐同一个人。人设不写进文件。

## 文件

- `x-engage/SKILL.md`：每次运行的步骤
- `x-engage/references/reply-types.md`：起草时才读的十种写法，中文和英文各有一个形状

许可见 [MIT](LICENSE)。
