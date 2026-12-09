# x-engage

给中文用户和英文用户用的 Agent Skill。它读你自己的 X 账号，找出值得评论、引用或转发的中文或英文帖，并写出你复制后自己去发的文案。

一次运行会先给你一张人设卡：赛道、语言、语气、不碰的话题。你用中文问，这张卡就用中文。你用英文问，这张卡就用英文。赛道和语言都能从简介和近 90 天的帖子里看出来时，同一次回复里继续给最多 8 张卡片：5 条评论、2 条引用配文、1 条纯转发。草稿跟原帖走，中文帖写中文，英文帖写英文。看不出来的栏留空，你补上再继续。

文案由你自己贴到 X 上。这个 skill 不代发、不点赞、不关注、不转发，也不写你的原创帖。

## 安装

Cursor 里全局使用：

```bash
mkdir -p ~/.cursor/skills
cp -R skills/x-engage ~/.cursor/skills/x-engage
```

只在当前项目里使用：

```bash
mkdir -p .cursor/skills
cp -R skills/x-engage .cursor/skills/x-engage
```

安装后新开一轮对话。对话需要已经接上 X 的只读能力。

## 开始

```text
养号，我的账号是 @你的用户名
```

也可以说「找帖评论」「起草引用」或 `reply drafts`，并带上你的用户名。

人设只在这一次对话里生效。你直接改赛道、语言、语气或不碰的话题，这一次按你改的来。语言栏默认只有中文和 English。

## 记录

建议过的作者和帖子写在你电脑上的 `~/.x-engage/<用户名>.md`，保留 14 天，避免连续推荐同一个人。人设不写进文件。

## 文件

- `skills/x-engage/SKILL.md`：每次运行的步骤
- `skills/x-engage/references/reply-types.md`：起草时才读的十种写法，中文和英文各有一个形状

选帖时看作者体量、帖子新不新、还有没有位置说话，以及按帖子选写法。这些判断参考了公开 skill 的做法。这里的步骤和正文是按这个仓库的约定写的。

## 许可

[MIT](LICENSE)

---

# x-engage

An agent skill for Chinese and English users. It reads your own X account, finds Chinese or English posts worth a reply, quote, or repost, and drafts the copy you paste yourself.

A run starts with a profile card: niche, languages, tone, and topics to avoid. Ask in Chinese and the card is Chinese. Ask in English and the card is English. When niche and language can be read from your bio and the last 90 days of posts, the same reply continues with up to 8 cards: 5 replies, 2 quote captions, and 1 plain repost. A Chinese post gets a Chinese draft. An English post gets an English draft. Empty fields stay empty until you fill them.

You post the copy yourself. The skill does not post, like, follow, or repost, and it does not write your original posts.

## Install

For Cursor, user-wide:

```bash
mkdir -p ~/.cursor/skills
cp -R skills/x-engage ~/.cursor/skills/x-engage
```

For the current project only:

```bash
mkdir -p .cursor/skills
cp -R skills/x-engage .cursor/skills/x-engage
```

Start a new chat after installing. The chat needs a read-only X connection.

## Start

```text
养号，我的账号是 @yourhandle
```

`找帖评论`, `起草引用`, and `reply drafts` also start a run. Include your handle.

The profile lasts for this chat only. Edit niche, languages, tone, or topics to avoid in your reply, and this run uses your wording. Languages default to 中文 and English.

## Log

Suggested authors and posts are written to `~/.x-engage/<handle>.md` on your computer and kept for 14 days, so the next run does not repeat them. The profile is not saved.

## Files

- `skills/x-engage/SKILL.md`: the steps for a run
- `skills/x-engage/references/reply-types.md`: the ten draft shapes, with a Chinese and an English example

Post selection uses account size, freshness, and whether you can add a line, then picks a shape for the post. Those judgments follow public skills. The steps and the copy here are written for this repo.

## License

[MIT](LICENSE)
