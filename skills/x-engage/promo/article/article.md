# x-engage 长文（X Article）终稿

Grok 起草，Claude Opus 润色，再按受众改过一版。读者是在 X（Twitter）上做内容的创作者，他们要的是涨粉和曝光。中文、英文各一篇，各自独立成文，不是逐句对译。

事实只来自仓库和一次真实运行的截图。没有编造涨粉或曝光的数据，没有提作者粉丝数，没有提加密货币，没有提竞品。

## 发布说明

- 封面：中文用 `article-cover-zh.jpg`，英文用 `article-cover-en.jpg`。两张都是 1500×600（5:2），X 长文封面的比例。
- 正文里的 `[配图: 文件名]` 和 `[Image: filename]` 是插图位置。`post-*.jpg` 都在 `../images/`，`run-card.png` 在本目录。发之前把方括号标记删掉，把图插进去。
- `[如果你照着发出去、作者也回了，截图可以放在这里]` 是预留位。有了真实回应的截图再补，没有就整行删掉。
- 分享帖是文章发出后用来引流的短帖，贴上文章链接。

## 配图清单

| 标记 | 文件 | 放在哪 |
| :-- | :-- | :-- |
| 封面 | `article/article-cover-zh.jpg` / `article-cover-en.jpg` | 文章封面 |
| post-01-weights.jpg | `images/post-01-weights.jpg` | 三个权重数字之后 |
| post-07-filters.jpg | `images/post-07-filters.jpg` | 三关筛选之后 |
| post-04-eight-drafts.jpg | `images/post-04-eight-drafts.jpg` | 8 张草稿之后 |
| post-02-before-after-zh.jpg / post-02-before-after.jpg | `images/` | 前后对比之后 |
| run-card.png | `article/run-card.png` | 真实运行那一段 |
| post-08-you-send.jpg | `images/post-08-you-send.jpg` | 「发送键在你这边」之后 |

---

# 中文

**标题：** 想涨粉、想要曝光，就从一条回复开始

**副标题：** 写给在 X 上做内容的人：你要的曝光和涨粉，都发生在别人还热的帖子下面。

**封面：** article-cover-zh.jpg

你在 X 上做内容，要的是两样东西：涨粉，还有曝光。点赞这两样都给不了你。

一条写在对的帖子下面的回复可以。那条帖正在被人看，你的回复就出现在这些人眼前，这是曝光。你那句话要是具体，就有人点进你的主页、按下关注，这是涨粉。你自己后面发的帖，才会被更多人看到。

我去翻了 X 公开的排序代码，就是想确认这条路是不是真的。看完以后，我再也不回「太准了，这篇我存下来」这种话了。

让我改主意的是一个负数。你不用跟着去看代码，记住三个数就够了。下面按我读的顺序写，最后是我为这件事做的一个小工具，还有怎么装。

点赞的权重是 0.708，回复是 5.0，静音作者是 -58.8。静音的意思是，读者决定以后少看到你这个人。我本来只想比一比回复和点赞哪个重，结果在 -58.8 这里停了很久。

这组数在 X 的开源仓库 xai-org/x-algorithm 里。文件上写着，它们是 2026 年 12 月 9 日从 X 当时的线上设置同步下来的。X 随时可能改，下面说的是我读到的这一版。

[配图: post-01-weights.jpg]

## 这三个数在乘什么

X 把一条内容推给某个读者之前，会先估计：这个人看到它，有多大可能点赞，多大可能回复，多大可能把作者静音。权重乘的，就是这几个预测出来的可能性。

帖子下面已经有多少个赞、多少条回复，不进这道乘法。所以别拿 5.0 除以 0.708，去算一条回复顶几个赞，这么算不对。

回复的权重大，是因为回复少见。点赞是拇指碰一下。回复得停下来，想一句说得出口的话，再发出去。

静音是负数，而且比前两个大得多。只要 X 估计某个读者可能因此把作者静音，这一项就会把分数狠狠往下拉。一条像机器人写的、让人烦的回复，伤害可以比不回还大。

这三个数我最后记住了两件事。回复和引用比点赞重得多。让人想静音你的回复，还不如不发。

所以创作者要的那两样，走的是同一条路。去一条还热的帖下面，留下一句作者接得住的话。点赞省事，但不把你带到任何人面前。

## 创作者的曝光和涨粉，发生在哪

你自己发一条帖，看到的人基本是已经关注你的人。想碰到还没关注你的人，最实在的位置是别人的帖子下面：那条帖已经有人在读，作者也还在看回复。你那句话要扣住这条帖本身，读起来像你平时会说的话。看见它的人，才有理由点进你的主页。点进去的人里，才有人关注你。这就是曝光，也是涨粉。

道理不难，难在手做。帖子还热的时候，你得先找到一条值得回的，再把想法压成一句不空的话。时间一紧，写出来的常常就是「太准了」。作者没什么可接的，看帖的人也没理由点进你的主页。要是写得再像机器人一点，还可能撞上那个 -58.8。

很多人做到这里就停了。要么干脆不回，要么把帖子丢给 AI，拿回一句空泛的夸奖。

## 所以我做了 x-engage

x-engage 是一个免费的开源技能，MIT 协议，放在我的 X-SKILLS 工具包里，给在 X 上做内容的人用。你把它装进 AI 助手，找帖和起草这两件麻烦事就交给它。用起来是这样的。

你只需要输入一句：/x-engage @你的用户名。

它先读你的账号，包括简介、置顶帖和最近约 80 条帖子，然后给你一张人设卡，写下它理解的你：做什么领域，用什么语言，什么语气。哪里不对，你直接改。领域或语言要是读不出来，它会先停下来问你，不会硬猜。

接着它去找帖，每一条都要过三关：作者粉丝是你的 10 到 100 倍，帖子发出不到 90 分钟，回复少于 20 条。这三关卡的就是曝光。对方的读者值得你去碰，帖子还在被推，你的回复不会被埋掉。引战帖、抽奖、回复即参与、广告、你最近刚回过的作者、你说过不碰的话题，一律跳过。

[配图: post-07-filters.jpg]

过了关的帖，它最多写 8 张草稿：5 条回复，2 条引用，1 条转发。5 条回复各用一种不同的写法，从十种里挑。每条都得提到原帖里一个具体的东西，不许有空泛的夸奖，也不加话题标签。字数按 X 自己的规则数，一个汉字算 2，一个表情算 2，一个链接算 23。句子长短和用词，照着你自己的帖子学。原帖是中文就写中文，是英文就写英文。过关的帖不够，它就少给几张，不会编帖子凑数。

[配图: post-04-eight-drafts.jpg]

最后，它会告诉你先发哪一张。复制、粘贴、发送，这一步留给你自己。

## 同一条帖，差在下一句

原帖：「按使用量计价，是 SaaS 最公平的方式。」

常见的回复：「太准了，这篇我存下来。」

x-engage 的草稿：「按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。」

第一条，作者没有一句可以接。第二条先认下「好解释」这部分，再指出帖子没写到的地方。作者有理由回你，关心定价的读者也有理由点开你的主页。这种写法叫先同意再分歧。

[配图: post-02-before-after-zh.jpg]

放进卡片里，它长这样：

```
1. 回复
作者：@name · 粉丝约 12000 · 20 分钟前 · 6 条回复
原帖：按使用量计价，是 SaaS 最公平的方式。
写法：先同意再分歧
字数：68/200
草稿：按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。
```

卡片上的每一行都有用。作者那一行让你一眼判断这条帖还值不值得回：账号多大，发出多久，下面已经有几条回复。原帖是一句话摘要，方便你核对它有没有读偏。写法告诉你它用了十种里的哪一种，同一轮的 5 条回复不会重复。字数按 X 的规则数，压在 200 以内才给你看。为什么那一行是它挑中这条的理由，通常是「刚发出不久、回复还少、正好落在你常写的话题上」里的某一条。最下面的草稿可以直接复制，贴到原帖下面发出去。

下面这张是一次真实运行。人设卡把我的领域读成 AI 变现和早期 AI 创业公司拆解，语气读成第一人称，长帖习惯先亮观点再摆数据，日常比较随意，偶尔用个表情。它推荐的第一张卡，是去回一条才发出 2 分钟、还没有任何回复的帖，草稿里用上了我前一天晚上刚写过的东西。

[配图: run-card.png]

[如果你照着发出去、作者也回了，截图可以放在这里]

## 发送键在你这边

x-engage 只读 X。它不发帖，不点赞，不关注，不转发，也不发私信。每一条都是你自己看过，自己按的发送。

[配图: post-08-you-send.jpg]

它不需要 API 密钥，也不需要 Premium。Grok 和 Grok Bot 自己就能搜 X，其他工具要接一个 X 连接器或 MCP。读不到 X 的时候，它会说清楚缺什么，然后停下，不会编帖子给你。

它会记住最近 14 天推荐过谁，存在你电脑上的一个小文件里：~/.x-engage/你的用户名.md。这样下次不会把你带回同一批人那里。这个文件只记作者、动作和链接，不记你的人设卡。你要是用的是聊天软件、存不了文件，它会在回复末尾把这份记录打印出来，你下次运行时贴回去就行。

## 一分钟装上

最省事的是 Grok Bot。在和它的一对一对话里发这句：

```
Install the x-engage skill from https://github.com/Noel0Kwan/X-SKILLS (folder skills/x-engage) as a private skill.
```

装好后发 /x-engage @你的用户名。想让它定时跑，再发一句：

```
Every weekday at 9:00, run x-engage for @yourhandle and send me the cards.
```

用别的聊天软件也行。打开 https://github.com/Noel0Kwan/X-SKILLS/blob/main/skills/x-engage/prompts/x-engage.md ，点 Raw，全选复制，贴成新对话的第一条消息，再发 x-engage @你的用户名。在 Grok 的对话里它能直接搜 X。别的软件要是读不到 X，它会直说。

如果你用编程工具，一两条命令就够：

```
# Claude Code
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-skills@noel0kwan

# Codex、Cursor、GitHub Copilot、OpenCode、Grok Build
npx skills add Noel0Kwan/X-SKILLS -g

# Gemini CLI
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS
```

## 今天跑一次

现在就装上，今天跑一次。它会告诉你先发哪一张，你就把那一张发出去。发出去的那一下，就是今天有一批本来看不到你的人，看到了你。曝光和涨粉都从这一下开始。

仓库：https://github.com/Noel0Kwan/X-SKILLS

**分享帖（93 字）：**

```
想在 X 上涨粉、想要曝光，点赞帮不上忙。回复比点赞重得多，静音作者是 -58.8，像机器人的回复比不回还亏。x-engage 帮你找还热的帖，起草一句具体的回复，你自己发。今天跑一次。
```

---

# English

**Title:** Followers and Impressions Start With One Reply

**Subtitle:** For people who create on X: the impressions and the followers you want both happen under someone else's post, while it's still fresh.

**Cover:** article-cover-en.jpg

If you create on X, you want two things: more followers, and more impressions. Likes give you neither.

A reply under the right post can. That post is already being read, so your reply shows up in front of people who don't follow you yet. That's impressions. If the line is specific, some of them open your profile and follow. That's followers. Your own posts get seen by more people after that.

I went through the ranking code X published to check whether this was actually how it works. By the end I had stopped writing "So true, bookmarking this."

What changed my mind was a negative number. You don't need to read any code to follow along. Three numbers are enough, and I'll walk through them in the order I found them, then show you the small tool I built because of them, and how to install it.

A like is weighted 0.708. A reply is weighted 5.0. Muting the author is weighted -58.8. Muting is what a reader does when they've decided they want to see less of someone.

I went in to compare replies with likes. I ended up stuck on the -58.8.

These numbers live in X's open-source repo, xai-org/x-algorithm. The file says they were synced from X's live settings on December 9, 2026. X can change them at any time, so read this as a snapshot of the version I saw.

[Image: post-01-weights.jpg]

## What the weights multiply

Before X shows a post to someone, it estimates what that person is likely to do with it: how likely they are to like it, to reply, to mute the author. Each weight multiplies one of those predicted chances.

The likes and replies already sitting under a post don't enter this math at all. That's also why you can't divide 5.0 by 0.708 and get an exchange rate between replies and likes.

Replies get the bigger weight because they're rarer. A like is a thumb tap. A reply means stopping, thinking of something you would actually say out loud, and sending it.

The mute weight is negative and far larger than the other two. If X expects a reader might mute the author over what they're seeing, that term pulls the score down hard. A reply that reads like a bot, the kind that irritates people, can cost more than saying nothing.

I walked away with two rules. Replies and quotes matter far more than likes. A reply that makes people want to mute you is worse than silence.

So the two things a creator wants come from the same place. Show up under a post that's still fresh, and leave a line the author can answer. A like is easy. It doesn't put you in front of anyone new.

## Where a creator's impressions and followers come from

Post something yourself and the people who see it are mostly people who already follow you. To reach people who don't, the practical place is under someone else's post: it already has readers, and the author still reads replies. Your line has to be about that post, and it has to sound like you. That's what gives a stranger a reason to open your profile, and a reason to follow. Impressions first, followers after.

Doing it by hand is the tedious part. You have to find a post worth answering while it's still fresh, then get your thought down to one line that actually says something. When you're in a hurry, you type "Great point!" The author has nothing to answer. Nobody scrolling the thread has a reason to tap your name. And if it sounds canned enough, you're flirting with that -58.8.

That's where most people give up. They either stop replying, or they paste the post into an AI and get back a polished compliment that says nothing.

## So I built x-engage

x-engage is a free Agent Skill, MIT licensed, in my X-SKILLS pack at https://github.com/Noel0Kwan/X-SKILLS. It's for people who create on X. You add it to your AI assistant, and it takes over the two annoying parts: finding the post and drafting the line.

It starts with one line from you: /x-engage @yourhandle.

It reads your bio, your pinned post and roughly your 80 most recent posts, then shows you a profile card with your niche, your languages and your tone. You can correct anything on it. If it can't work out your niche or your language, it asks you before going further.

Then it goes looking for posts, and each one has to clear three checks. The author has 10x to 100x your followers. The post is under 90 minutes old. It has fewer than 20 replies. Those checks are about impressions: their readers are worth reaching, the post is still being shown, and your reply won't be buried. Rage bait, giveaways, reply-to-win posts, ads, authors you've replied to recently and topics you've said to avoid are all skipped.

[Image: post-07-filters.jpg]

From whatever passes, it writes up to 8 drafts: 5 replies, 2 quotes and 1 repost. Each of the 5 replies uses a different type, picked from a set of ten. Every draft has to mention something specific from the post. Empty praise is banned, and so are hashtags. Length is measured with X's own counter, where a Chinese character counts as 2, an emoji as 2 and a link as 23. It borrows your sentence length and word choice from your own posts, and each draft is written in the language of the post it answers. If only a few posts pass, you get fewer cards. It never invents a post to fill the gap.

[Image: post-04-eight-drafts.jpg]

Finally, it tells you which card to post first.

## Same post, different next line

Here's a post: "Usage-based pricing is the fairest model for SaaS."

A typical reply: "So true, bookmarking this."

The x-engage draft: "Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay."

The author can't do anything with the first one. The second accepts the part that's true, then points at the thing the post left out. Now the author has a reason to write back, and anyone following the pricing conversation has a reason to check your profile. That type is called "agree, then the fork."

[Image: post-02-before-after.jpg]

On a card, it looks like this:

```
1. Reply
Author: @name · about 12,000 followers · 20 min ago · 6 replies
Post: Usage-based pricing is the fairest model for SaaS.
Type: Agree, then the fork
Length: 96/200
Draft: Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay.
```

Every line on the card earns its place. The author line lets you judge at a glance whether the post is still worth your time: how big the account is, how old the post is, how crowded the replies are. The post line is a one-line summary so you can check it didn't misread the original. Type tells you which of the ten approaches it used, and the 5 replies in one run never repeat a type. Length is X's own count, and a draft only gets shown once it's under 200. Why is the reason this post was kept, usually some mix of "just posted, few replies, and it sits on a topic you already write about." The draft at the bottom is ready to copy and paste under the post.

And this is a real run on my own account. The profile card read my niche as AI monetization and breakdowns of early-stage AI startups. It read my tone as first person, longer posts that open with a view and then bring data, casual day to day, with the occasional emoji. The first card it recommended was a reply to a post that was only 2 minutes old and had 0 replies, and the draft used something I had written the night before.

[Image: run-card.png]

[If you post one and the author replies, that screenshot belongs here]

## You hold the send button

x-engage only reads X. It never posts, likes, follows, reposts or sends DMs. Anything that goes out, you read first and send yourself.

[Image: post-08-you-send.jpg]

You don't need an API key or Premium. Grok and Grok Bot can search X on their own. Other tools need an X connector or an MCP server. If yours can't read X, x-engage tells you what's missing and stops. It won't make posts up.

It keeps 14 days of memory in a small local file, ~/.x-engage/yourhandle.md, so it doesn't keep sending you back to the same people. The file stores only the author, the action and the link, not your profile card. In a chat app that can't save files, it prints the list at the end of the reply, and you paste it back in next time.

## Install it in a minute

The easiest path is Grok Bot. In a one-to-one chat, send this:

```
Install the x-engage skill from https://github.com/Noel0Kwan/X-SKILLS (folder skills/x-engage) as a private skill.
```

Then send /x-engage @yourhandle. If you'd like it on a schedule, send:

```
Every weekday at 9:00, run x-engage for @yourhandle and send me the cards.
```

Any other chat app works too. Open https://github.com/Noel0Kwan/X-SKILLS/blob/main/skills/x-engage/prompts/x-engage.md, click Raw, copy all of it, paste it as the first message of a new chat, then send x-engage @yourhandle. In a Grok chat it can search X directly. If your app can't read X, it will say so.

If you use a coding tool, it's one or two commands:

```
# Claude Code
claude plugin marketplace add Noel0Kwan/X-SKILLS
claude plugin install x-skills@noel0kwan

# Codex, Cursor, GitHub Copilot, OpenCode, Grok Build
npx skills add Noel0Kwan/X-SKILLS -g

# Gemini CLI
gemini extensions install https://github.com/Noel0Kwan/X-SKILLS
```

## Run it once today

Install it and run it once today. It will tell you which card to post first. Post that one. That single reply is you showing up in front of people who wouldn't have seen you otherwise. Impressions and followers both start there.

Repo: https://github.com/Noel0Kwan/X-SKILLS

**Share post (236 characters):**

```
You create on X and want followers and impressions. Likes don't deliver either. A reply is weighted 5.0, a like 0.708, and muting the author -58.8. x-engage finds a fresh post and drafts a specific reply. You send it. Run it once today.
```
