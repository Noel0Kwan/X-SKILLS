# x-engage 长文（X Article）终稿

Grok 起草。受众改成在 X 上做内容、想涨粉和要曝光的创作者之后，这一版由 Gemini 润色。中文、英文各一篇，各自独立成文，不是逐句对译。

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

你在 X 上做内容，要的就是两样东西：涨粉，还有曝光。点赞这两样都给不了你。

一条写在对的帖子下面的回复可以。我去翻了 X 公开的排序代码，就是想确认这条路是不是真的。看完之后，我再也不回「太准了，这篇我存下来」这种话了。

让我改主意的是一个负数。你不用跟着去翻代码，记住三个数就够。我按当时看到的顺序讲一遍，后面再说我顺手做的一个小工具，怎么装也写在最后。

点赞的权重是 0.708，回复是 5.0，静音作者是 -58.8。静音的意思是，读者决定以后不想再看到你这个人。我本来只是想比一比回复和点赞差多少，结果在 -58.8 这里停了很久。

这组数在 X 的开源仓库 xai-org/x-algorithm 里。文件里写明，它们是 2026 年 12 月 9 日从 X 当时的线上设置同步下来的。X 随时可能改，下面说的只是我读到的这一版。

[配图: post-01-weights.jpg]

## 这三个数在乘什么

X 把一条内容推给某个读者之前，会先算一笔账：这个人刷到它，有多大可能点赞、回复，或者干脆把作者静音。这几个权重乘的，就是预测出来的可能性。

帖子下面已经攒了多少个赞、多少条回复，不进这道乘法。所以别拿 5.0 除以 0.708，去算一条回复顶几个赞，这么算不对。

回复的权重高，是因为回复少见。点赞是拇指碰一下屏幕。回复得停下来，想一句真能说出口的话，打完再发出去。

静音是负数，而且绝对值比前两个大得多。只要 X 估计某个读者可能会因为你这条内容顺手点静音，这一项就会把分数狠狠往下拽。一条像机器人写的、让人烦的回复，伤的可能比不回还重。

读完这三个数，我只记住了两件事：回复和引用比点赞重得多；让人想把你静音的回复，不如不发。

## 创作者的曝光和涨粉，发生在哪

你自己发一条帖，刷到的大多是已经关注你的人。想碰到还没关注你的人，最实在的位置在别人的帖子下面：那条帖刚发出不久，正在被人看，作者也还在翻回复。你留下一句具体、扣着原帖走，读起来又像你平时会说的话，你的名字就会出现在这些陌生人眼前，这是曝光。其中有人顺手点进你的主页，再按下关注，这就是涨粉。等你自己再发帖，能看到的人才会慢慢多起来。

道理不难，麻烦在手做。帖子还热的时候，你得先刷到一条值得回的，再在几分钟里把想法压成一句不空的话。时间一紧，写出来的往往又是「太准了」。作者没法接，看帖的人也没理由点进你的主页。写得再像模板一点，还可能撞上那个 -58.8。

不少人走到这里就停了。要么干脆不回，要么把原帖丢给 AI，拿回一句圆滑但什么也没说的夸奖。

## 所以我做了 x-engage

x-engage 是一个免费的开源技能，MIT 协议，放在我的 X-SKILLS 工具包里，给在 X 上做内容的人用。你把它装进 AI 助手，找帖和起草这两件最费劲的事就交给它。

用起来只需要发一句：/x-engage @你的用户名。

它先读你的账号，包括简介、置顶帖和最近约 80 条帖子，然后给你一张人设卡，写明它读出来的你：做什么领域，用什么语言，平时什么语气。哪里不对，你直接改。要是你的领域或语言实在读不出来，它会先停下来问你，不会硬猜。

人设确认完，它就去找帖。每一条候选帖都得过三关：作者粉丝数是你的 10 到 100 倍，帖子发出不到 90 分钟，下面回复少于 20 条。这三关管的就是曝光：对方的读者值得你去碰，帖子还在被推，你的回复也不会刚发就被埋掉。引战帖、抽奖、回复即参与、广告、你最近刚回过的作者，还有你说过不碰的话题，一律跳过。

[配图: post-07-filters.jpg]

过了关的帖，它最多写 8 张草稿：5 条回复，2 条引用，1 条转发。5 条回复各用一种不同的写法，从十种里挑。每条都必须提到原帖里一个具体的东西，不许有空泛的夸奖，也不加话题标签。字数按 X 自己的规则数，一个汉字算 2，一个表情算 2，一个链接算 23。句子的长短和用词习惯，它会照着你平时发的帖去学。原帖是中文就写中文，是英文就写英文。过关的帖不够，它就少给几张，不会编帖子凑数。

[配图: post-04-eight-drafts.jpg]

出完草稿，它会告诉你先发哪一张。复制、粘贴、发送，这最后一步留给你自己。

## 同一条帖，差在下一句

原帖：「按使用量计价，是 SaaS 最公平的方式。」

常见的回复：「太准了，这篇我存下来。」

x-engage 的草稿：「按使用量计价确实好解释。它解释不了的是，重用户正好是留下来的那些人。」

第一条，作者想回都不知道怎么接。第二条先认下「好解释」这部分，再指出原帖没写到的地方。作者有话可接，关心定价的读者也有理由点开你的主页看看。这种写法叫先同意再分歧。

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

卡片从上往下读就行。作者那一行让你一眼判断这条帖还值不值得花时间：账号多大，发出多久，下面已经有几条回复。原帖是一句话摘要，方便你核对它有没有读偏。写法标明它用的是十种里的哪一种，字数压在 200 以内才放出来。实际跑出来的卡片还会附一行「为什么」，写明挑中这条的理由，通常是刚发出不久、回复还少，又正好落在你常写的话题上。最下面的草稿可以直接复制，贴到原帖下面发出去。

下面这张是我自己账号的一次真实运行。人设卡把我的领域读成 AI 变现和早期 AI 创业公司拆解，语气读成第一人称，长帖习惯先亮观点再摆数据，日常比较随意，偶尔用个表情。它排在第一张的推荐，是去回一条才发出 2 分钟、还没有任何回复的帖，草稿里直接用上了我前一天晚上刚写过的东西。

[配图: run-card.png]

[如果你照着发出去、作者也回了，截图可以放在这里]

## 发送键在你这边

x-engage 只读 X。它不发帖，不点赞，不关注，不转发，也不发私信。发出去的每一句话，都是你自己看过、自己按下发送的。

[配图: post-08-you-send.jpg]

它不需要 API 密钥，也不需要 Premium。Grok 和 Grok Bot 自己就能搜 X，其他工具要接一个 X 连接器或 MCP。要是你的环境读不到 X，它会说清楚缺什么，然后停下来，不会自己编帖子交差。

它会把最近 14 天推荐过谁记在你电脑上的一个小文件里：~/.x-engage/你的用户名.md，免得老把你带回同一批人下面。这个文件只记作者、动作和链接，不记你的人设卡。你要是用的是聊天软件、存不了本地文件，它会在回复最后把这份记录打出来，下次跑之前贴回去就行。

## 一分钟装上

最省事的是 Grok Bot。在和它的一对一对话里发这句：

```
Install the x-engage skill from https://github.com/Noel0Kwan/X-SKILLS (folder skills/x-engage) as a private skill.
```

装好后发 /x-engage @你的用户名。想让它定时跑，再发一句：

```
Every weekday at 9:00, run x-engage for @yourhandle and send me the cards.
```

用别的聊天软件也行。打开 https://github.com/Noel0Kwan/X-SKILLS/blob/main/skills/x-engage/prompts/x-engage.md ，点 Raw，全选复制，贴成新对话的第一条消息，再发 x-engage @你的用户名。在 Grok 对话里它能直接搜 X；别的软件如果读不到 X，它会直说。

用编程工具的话，一两条命令就行：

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

现在装上，今天跑一次。它会告诉你先发哪一张，你把那一张发出去就行。这一条发出去，今天就会有一批原本刷不到你的人看到你。曝光和涨粉，都从这一条开始。

仓库：https://github.com/Noel0Kwan/X-SKILLS

**分享帖（127 字）：**

```
在 X 上想涨粉、拿曝光，点赞帮不上忙。我翻了 X 开源的排序权重：点赞 0.708，回复 5.0，静音 -58.8。一条像机器人的敷衍回复，可能比不回还伤。所以我做了个开源工具 x-engage，帮你找刚发的帖、按你的语气起草回复，发送键还是你自己按。
```

---

# English

**Title:** Followers and Impressions Start With One Reply

**Subtitle:** For people who create on X: the impressions and the followers you want both happen under someone else's post, while it's still fresh.

**Cover:** article-cover-en.jpg

If you create on X, you want two things: more followers, and more impressions. Likes give you neither.

A reply under the right post can. I went through X's open-source ranking code to check whether that's actually how the feed works. By the end, I had stopped writing "So true, bookmarking this."

What changed my mind was a negative number. You don't need to read the code yourself. Three numbers are enough. I'll walk through them in the order I found them, then show you the small tool I built because of them, and how to install it.

A like is weighted 0.708. A reply is weighted 5.0. Muting the author is weighted -58.8. Muting is what a reader hits when they've decided they want to see less of you.

I went in to compare replies with likes. I ended up stuck on the -58.8.

These numbers live in X's open-source repo, xai-org/x-algorithm. The file says they were synced from X's live settings on December 9, 2026. X can change them at any time, so read this as a snapshot of the version I saw.

[Image: post-01-weights.jpg]

## What the weights multiply

Before X shows a post to someone, it estimates what that person is likely to do: like it, reply to it, or mute the author. Each weight multiplies one of those predicted probabilities.

The likes and replies already sitting under a post don't enter this math at all. That's also why you can't divide 5.0 by 0.708 and get an exchange rate between replies and likes.

Replies get the bigger weight because they're rare. A like is a thumb tap. A reply means stopping, thinking of something you'd actually say out loud, and hitting send.

The mute weight is negative and dwarfs the other two. If X expects a reader might mute the author over what they're seeing, that term drags the score down hard. A canned reply that irritates people can cost more than staying quiet.

I left with two rules. Replies and quotes matter far more than likes. A reply that makes people want to mute you is worse than saying nothing.

## Where a creator's impressions and followers come from

Post something on your own account and the people who see it are mostly people who already follow you. To get in front of people who don't, the practical spot is under someone else's fresh post: it already has readers, and the author is still checking replies. Leave a specific line that actually speaks to the post and sounds like you, and you show up in front of strangers. That's impressions. Some of them open your profile and follow. That's followers. Your own posts start reaching more people after that.

The idea is simple. Doing it by hand is where it breaks down. You have to spot a post worth answering while it's still fresh, then get a real thought down to one line. When you're in a hurry, you type "Great point!" The author has nothing to answer. Nobody scrolling the thread has a reason to tap your name. And if it sounds bot-written enough, you're flirting with that -58.8.

That's where most people quit. They either stop replying, or they paste the post into an AI and get back a polite compliment that says nothing.

## So I built x-engage

x-engage is a free, MIT-licensed Agent Skill in my X-SKILLS pack, built for people who create on X. Add it to your AI assistant, and it handles the two tedious parts: finding the post and drafting the line.

It starts with one line from you: /x-engage @yourhandle.

First it reads your bio, your pinned post, and roughly your 80 most recent posts, then hands you a profile card with your niche, your languages, and your tone. Fix anything it got wrong. If it can't tell your niche or your language, it stops and asks instead of guessing.

Next it looks for posts. Each candidate has to clear three checks: the author has 10x to 100x your followers, the post is under 90 minutes old, and it has fewer than 20 replies. Those checks are about impressions. Their readers are worth reaching, the post is still getting shown, and your reply won't get buried. Rage bait, giveaways, reply-to-win threads, ads, authors you've replied to recently, and topics you've asked to avoid are all skipped.

[Image: post-07-filters.jpg]

From whatever passes, it writes up to 8 drafts: 5 replies, 2 quotes, and 1 repost. Each of the 5 replies uses a different type from a set of ten. Every draft has to point to something specific in the post. Empty praise is banned, and so are hashtags. Length uses X's own counter, where a Chinese character counts as 2, an emoji as 2, and a link as 23. It borrows your sentence length and word choice from your own posts, and writes each draft in the language of the post it answers. If only a few posts pass, you get fewer cards. It never invents a post to fill the gap.

[Image: post-04-eight-drafts.jpg]

At the end, it tells you which card to post first. Copying, pasting, and hitting send stay with you.

## Same post, different next line

Here's a post: "Usage-based pricing is the fairest model for SaaS."

A typical reply: "So true, bookmarking this."

The x-engage draft: "Usage pricing is easy to explain. It does not explain why the heavy users are the ones who stay."

The author can't do anything with the first one. The second accepts the part that holds up, then points at what the post left out. Now the author has something to answer, and anyone reading the pricing thread has a reason to check your profile. That type is called "agree, then the fork."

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

You read the card top to bottom. The author line tells you at a glance whether the post is still worth your time: account size, post age, and reply count. The post line is a one-line summary so you can check it didn't misread the original. Type names which of the ten approaches it picked, and length stays under 200 on X's counter before a draft is shown. Full cards also include a short Why line explaining the pick, usually some mix of just posted, few replies, and right on a topic you already write about. The draft at the bottom is ready to copy and paste under the post.

Here is a real run on my own account. The profile card read my niche as AI monetization and breakdowns of early-stage AI startups. It read my tone as first person, longer posts that open with a view and then bring data, casual day to day, with the occasional emoji. The first card it recommended was a reply to a post that was 2 minutes old with 0 replies, and the draft used something I had written the night before.

[Image: run-card.png]

[If you post one and the author replies, that screenshot belongs here]

## You hold the send button

x-engage only reads X. It never posts, likes, follows, reposts, or sends DMs. Nothing goes out unless you read it and hit send yourself.

[Image: post-08-you-send.jpg]

You don't need an API key or Premium. Grok and Grok Bot can search X directly. Other tools need an X connector or an MCP server. If yours can't read X, x-engage tells you what's missing and stops. It won't make posts up.

It keeps 14 days of memory in a small local file, ~/.x-engage/yourhandle.md, so it doesn't keep sending you back to the same people. That file stores only the author, the action, and the link, never your profile card. In a chat app that can't save local files, it prints the list at the end of the reply so you can paste it back next time.

## Install it in a minute

The easiest path is Grok Bot. In a one-to-one chat, send this:

```
Install the x-engage skill from https://github.com/Noel0Kwan/X-SKILLS (folder skills/x-engage) as a private skill.
```

Then send /x-engage @yourhandle. If you'd like it on a schedule, send:

```
Every weekday at 9:00, run x-engage for @yourhandle and send me the cards.
```

Any other chat app works too. Open https://github.com/Noel0Kwan/X-SKILLS/blob/main/skills/x-engage/prompts/x-engage.md and click Raw, copy all of it, paste it as the first message of a new chat, then send x-engage @yourhandle. In a Grok chat it can search X directly. If your app can't read X, it will say so.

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

Install it and run it once today. It will tell you which card to post first. Post that one. That single reply puts you in front of people who wouldn't have seen you otherwise. Impressions and followers both start there.

Repo: https://github.com/Noel0Kwan/X-SKILLS

**Share post (251 characters):**

```
Want more followers and impressions on X? Likes won't get you there. In X's open-source weights, like is 0.708, reply is 5.0, mute is -58.8. So I built x-engage, a free skill that finds fresh posts and drafts replies in your voice. You still hit send.
```
