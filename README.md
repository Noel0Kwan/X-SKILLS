This page is English first, then Chinese. The skill is for Chinese users as well as English users.

这一页前面是英文，后面是中文。中文用户同样适用。

# x-engage

An agent skill for Chinese and English users. It reads your own X account, finds Chinese or English posts worth a reply, quote, or repost, and drafts the copy you paste yourself.

Ask in Chinese and the profile card and notes are Chinese. Ask in English and they are English. A Chinese post gets a Chinese draft. An English post gets an English draft.

## What one run gives you

A profile card comes first: niche, languages, tone, and topics to avoid. When the niche and languages can be read from the bio and the last 90 days of posts, the same reply continues with up to 8 cards: 5 replies, 2 quote captions, and 1 plain repost. Empty fields stay empty until you fill them.

## What it does not do

You post the copy yourself. The skill does not post, like, follow, or repost, and it does not write your original posts.

## Install

From the root of the X-SKILLS repository:

```bash
mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage
```

If your current directory is already x-engage:

```bash
mkdir -p ~/.cursor/skills
cp -R . ~/.cursor/skills/x-engage
```

Start a new chat after installing. The chat needs a read-only X connection.

## Start

```text
养号，我的账号是 @yourhandle
```

`找帖评论`, `起草引用`, and `reply drafts` also start a run. Include your handle.

The profile lasts for this chat only. Edit the niche, languages, tone, or topics to avoid in your reply, and this run uses your wording. Languages default to 中文 and English.

## Log

Suggested authors and posts are written to `~/.x-engage/<handle>.md` on your computer and kept for 14 days, so the next run does not repeat them. The profile is not saved.

## Files

- `x-engage/SKILL.md`: the steps for a run
- `x-engage/references/reply-types.md`: the ten draft shapes, read only while drafting, with one Chinese and one English example each

Post selection uses account size, freshness, and whether you can add a line, then picks a shape for that post. Those judgments follow public skills. The steps and the copy here are written for this repo.

License: [MIT](LICENSE).

# x-engage

给中文用户和英文用户用的 Agent Skill。它读你自己的 X 账号，找出值得评论、引用或转发的中文或英文帖，并写出你复制后自己去发的文案。

你用中文提问，人设卡和说明就是中文。你用英文提问，就是英文。中文帖写中文草稿，英文帖写英文草稿。

## 一次运行会给你什么

先是一张人设卡：赛道、语言、语气、不碰的话题。赛道和语言都能从简介和近 90 天的帖子里看出来时，同一次回复继续给最多 8 张卡片：5 条评论、2 条引用配文、1 条纯转发。看不出来的栏留空，你补上再继续。

## 它不做什么

文案由你自己贴到 X 上。这个 skill 不代发、不点赞、不关注、不转发，也不写你的原创帖。

## 安装

在 X-SKILLS 仓库的根目录执行：

```bash
mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage
```

如果当前目录已经是 x-engage：

```bash
mkdir -p ~/.cursor/skills
cp -R . ~/.cursor/skills/x-engage
```

装好后新开一轮对话。对话需要已经接上 X 的只读能力。

## 开始

```text
养号，我的账号是 @你的用户名
```

「找帖评论」「起草引用」和 `reply drafts` 也可以，记得带上用户名。

人设只在这一次对话里生效。你直接改赛道、语言、语气或不碰的话题，这一次按你改的来。语言默认只有中文和 English。

## 记录

建议过的作者和帖子写在你电脑上的 `~/.x-engage/<用户名>.md`，保留 14 天，避免连续推荐同一个人。人设不写进文件。

## 文件

- `x-engage/SKILL.md`：每次运行的步骤
- `x-engage/references/reply-types.md`：起草时才读的十种写法，中文和英文各有一个形状

选帖时看作者体量、帖子新不新、还有没有位置说话，再按帖子选一种写法。这些判断参考了公开 skill 的做法。这里的步骤和正文是按这个仓库的约定写的。

许可见 [MIT](LICENSE)。
