This page is English first, then Chinese. The skill is for Chinese users as well as English users.

这一页前面是英文，后面是中文。中文用户同样适用。

<p align="center">
  <img alt="x-engage: show up where your readers already are" src="assets/banner.png" width="100%">
</p>

# x-engage

**Write the reply the author answers.**

x-engage is an agent skill for X (Twitter) creators. Give it your handle. It reads your account, finds fresh posts in your niche where a reply can still be seen, and drafts replies, quote captions, and a repost in your own voice. You post them by hand.

## Built by

**Noel Kwan.** Sharing pragmatic AI monetization workflows, decoding early-stage AI startup models (YC & beyond), and tracking crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## Why replies

X ranks For You with a weighted sum of predicted actions. The defaults below were synced from its live config on December 9, 2026:

| Action | Weight |
| :-- | --: |
| Like | 0.708 |
| Repost | 1.0 |
| Reply | 5.0 |
| Quote | 5.0 |
| Share in a DM | 5.0 |
| Follow the author | 4.0 |
| Copy the link to share | 20.0 |
| Extra on a reply between two people who follow each other | +15.0 |
| Not interested | −55.72 |
| Block | −31.2 |
| Mute | −58.8 |
| Report | −234.0 |

Source: [xai-org/x-algorithm](https://github.com/xai-org/x-algorithm/blob/main/vm-ranker/params.rs), noted in the file as `last sync 2026-12-09T00:49:33Z`.

Each weight multiplies the predicted chance that a reader will do that action. It does not count likes or replies. A reply weight of 5.0 beside a like weight of 0.708 does not mean one reply equals seven likes. Likes are common and replies are rare, so the reply weight is larger so the rarer action can move the ranking.

The direction is still plain. A reply and a quote outweigh a like. A reply between mutual follows gets another +15. "Not interested" is −55.72 and mute is −58.8, heavier than a real reply. "So true" and "bookmarking this" give the reader nothing to answer, and they are the replies people dismiss. x-engage writes the other kind.

## Before and after

The post:

> Usage-based pricing is the fairest model for SaaS.

A typical reply:

> So true, bookmarking this.

An x-engage draft:

> Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay.

The second one agrees, then names the case the post skipped. The author has a reason to answer it.

## What one run gives you

**A profile card first.** Niche, languages, tone, and topics to avoid, read from your bio, pinned post, and recent posts. If it cannot tell your niche or language, it shows the card and asks before searching.

**Up to 8 cards: 5 replies, 2 quote captions, and 1 plain repost.** Each post is picked so your reply still gets seen:

- The author has 10× to 100× your followers. Their readers are worth reaching, and the account is small enough that the author may still read replies.
- The post is under 90 minutes old, so your reply lands while it is still being shown.
- It has fewer than 20 replies, so yours is not buried.

**Drafts that sound like you.** Ten reply types, such as add a fact, name the missing case, or ask the skipped question. The five replies in one run all use different types. Each draft names a specific number, name, condition, or disagreement from the post. No hashtags, and it stays inside X's weighted length.

A card looks like this:

```text
1. Reply
Author: @name · about 12,000 followers · 20 min ago · 6 replies
Link: https://x.com/name/status/123
Post: Usage-based pricing is the fairest model for SaaS.
Type: Agree, then the fork
Why: Fresh, few replies, and it sits on the pricing work you already post about.
Draft:
Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay.
```

Ask in English and the cards are in English. Ask in Chinese and they are in Chinese. Each draft uses the language of the post it answers.

## Install

From the root of the X-SKILLS repository:

```bash
mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage
```

Start a new chat after installing. The chat needs a read-only X connection. No X API key is needed.

## Start

```text
/x-engage @yourhandle
```

Put your handle in the same message. To change the niche, tone, or topics to avoid for one run, write it in your reply to the card.

## What stays in your hands

You post every draft yourself. The skill does not post, like, follow, or repost, and it does not write your original posts.

## Log

Suggested authors and posts go to `~/.x-engage/<handle>.md` on your computer and are kept for 14 days, so the next run does not send you to the same people. Your profile card is not saved.

## Files

- `x-engage/SKILL.md`: the steps for a run
- `x-engage/references/reply-types.md`: the ten reply types, with one Chinese and one English example each

License: [MIT](LICENSE).

# x-engage

**写出作者会回的那条回复。**

x-engage 是给 X（Twitter）创作者用的 Agent Skill。你给它用户名，它先读你的账号，再在你的赛道里找刚发出、回复还能被看到的帖，用你自己的语气起草评论、引用配文和一条转发。发布由你亲手完成。

## 作者

**Noel Kwan** 分享能落地的 AI 变现流程，拆解早期 AI 创业公司的模式（YC，以及更早的一批），并跟踪加密周期与宏观流动性。不构成投资建议。

> Sharing pragmatic AI monetization workflows, decoding early-stage AI startup models (YC & beyond), and tracking crypto cycles & macro liquidity. NFA.

- Email: [noel0kwan@gmail.com](mailto:noel0kwan@gmail.com)
- X: [@noel0kwan](https://x.com/noel0kwan)
- GitHub: [@noel0kwan](https://github.com/Noel0Kwan)

## 为什么是回复

X 用一组权重把「读者接下来会做什么」的预测加总，用来排「为你推荐」。下面是 2026 年 12 月 9 日从线上配置同步下来的默认值：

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

来源：[xai-org/x-algorithm](https://github.com/xai-org/x-algorithm/blob/main/vm-ranker/params.rs)，文件里写着 `last sync 2026-12-09T00:49:33Z`。

每个权重乘的是「这个读者会做这件事」的预测概率，不是赞或回复的条数。回复 5.0、点赞 0.708，不能读成「一条回复等于 7 个赞」。点赞常见，回复少见，回复的权重大，是为了让这种少见的动作也能影响排序。

方向很清楚。回复和引用都比点赞重。互相关注的人之间再回一条，还要再加 15。「不感兴趣」是 −55.72，静音是 −58.8，比一条认真回复重得多。「太准了」「这篇我存下来」给不了读者可回的内容，也是最容易被人划走的那种回复。x-engage 写的是另一种。

## 改写前后

原帖：

> 按使用量计价，是 SaaS 最公平的方式。

常见的回复：

> 太准了，这篇我存下来。

x-engage 的草稿：

> 按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。

第二条先接住对方，再点出原帖没说的那种情况。作者有理由回它。

## 一次运行会给你什么

**先给一张人设卡。** 赛道、语言、语气、不碰的话题，从你的简介、置顶和近帖里读出来。看不出赛道或语言时，它先把卡发给你，问清楚再找帖。

**再给最多 8 张卡：5 条评论、2 条引用配文、1 条纯转发。** 每条帖都按「你的回复还能被看到」来挑：

- 作者粉丝是你的 10 到 100 倍。他的读者值得触达，账号又不至于大到作者完全不看回复。
- 帖子发出不到 90 分钟，你的回复落在它还在被推送的时候。
- 回复少于 20 条，你的不会被埋掉。

**草稿像你本人写的。** 十种写法，比如补一个事实、补一个反例、问那个被跳过的问题。同一次的 5 条评论写法各不相同。每条草稿都写到原帖里的具体数字、名字、条件或分歧。不加话题标签，长度控制在 X 的加权字数以内。

一张卡长这样：

```text
1. 评论
作者：@name · 粉丝约 12000 · 20 分钟前 · 6 条回复
链接：https://x.com/name/status/123
原帖：按使用量计价，是 SaaS 最公平的方式。
写法：先同意再分歧
为什么：刚发出，回复还少，正好是你常写的定价话题。
草稿：
按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。
```

你用中文提问，卡片就是中文。你用英文提问，卡片就是英文。每条草稿都用原帖的语言。

## 安装

在 X-SKILLS 仓库的根目录执行：

```bash
mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage
```

装好后新开一轮对话。对话需要已经接上 X 的只读能力，不需要 X API key。

## 开始

```text
/x-engage @你的用户名
```

用户名写在同一句里。想在这一次改赛道、语气或不碰的话题，直接回复在人设卡下面。

## 发布留在你手里

每条草稿都由你自己发。这个 skill 不代发、不点赞、不关注、不转发，也不写你的原创帖。

## 记录

建议过的作者和帖子写在你电脑上的 `~/.x-engage/<用户名>.md`，保留 14 天，下次不会把你带到同一批人那里。人设卡不保存。

## 文件

- `x-engage/SKILL.md`：每次运行的步骤
- `x-engage/references/reply-types.md`：十种写法，中文和英文各一个例子

许可见 [MIT](LICENSE)。
