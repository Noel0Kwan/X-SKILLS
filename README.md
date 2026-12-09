<script>
  (function () {
    var tag = (navigator.languages && navigator.languages[0]) || navigator.language || "en";
    document.documentElement.dataset.uiLang = /^zh/i.test(tag) ? "zh" : "en";
    document.documentElement.lang = document.documentElement.dataset.uiLang === "zh" ? "zh-Hans" : "en";
  })();
</script>
<style>
  html { color-scheme: light dark; }
  body {
    margin: 0 auto;
    max-width: 40rem;
    padding: 2.5rem 1.25rem 4rem;
    font-family: ui-sans-serif, system-ui, -apple-system, "Segoe UI", sans-serif;
    line-height: 1.65;
    background: Canvas;
    color: CanvasText;
  }
  h1 { font-size: 1.8rem; line-height: 1.25; margin: 0 0 0.75rem; }
  h2 { font-size: 1.12rem; margin: 1.8rem 0 0.45rem; }
  a { color: LinkText; }
  code { font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace; font-size: 0.92em; }
  pre {
    padding: 0.9rem 1rem;
    overflow: auto;
    border-radius: 10px;
    background: color-mix(in srgb, CanvasText 8%, Canvas);
  }
  html[data-ui-lang="zh"] #en { display: none; }
  html[data-ui-lang="en"] #zh { display: none; }
</style>

<div id="zh" lang="zh-Hans">
  <h1>x-engage</h1>
  <p>给中文用户和英文用户用的 Agent Skill。它读你自己的 X 账号，找出值得评论、引用或转发的中文或英文帖，并写出你复制后自己去发的文案。</p>
  <p>你用中文提问，人设卡和说明就是中文。你用英文提问，就是英文。中文帖写中文草稿，英文帖写英文草稿。</p>

  <h2>一次运行会给你什么</h2>
  <p>先是一张人设卡：赛道、语言、语气、不碰的话题。赛道和语言都能从简介和近 90 天的帖子里看出来时，同一次回复继续给最多 8 张卡片：5 条评论、2 条引用配文、1 条纯转发。看不出来的栏留空，你补上再继续。</p>

  <h2>它不做什么</h2>
  <p>文案由你自己贴到 X 上。这个 skill 不代发、不点赞、不关注、不转发，也不写你的原创帖。</p>

  <h2>安装</h2>
  <p>在 X-SKILLS 仓库的根目录执行：</p>
  <pre><code>mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage</code></pre>
  <p>如果当前目录已经是 x-engage：</p>
  <pre><code>mkdir -p ~/.cursor/skills
cp -R . ~/.cursor/skills/x-engage</code></pre>
  <p>装好后新开一轮对话。对话需要已经接上 X 的只读能力。</p>

  <h2>开始</h2>
  <pre><code>养号，我的账号是 @你的用户名</code></pre>
  <p>「找帖评论」「起草引用」和 <code>reply drafts</code> 也可以，记得带上用户名。</p>
  <p>人设只在这一次对话里生效。你直接改赛道、语言、语气或不碰的话题，这一次按你改的来。语言默认只有中文和 English。</p>

  <h2>记录</h2>
  <p>建议过的作者和帖子写在你电脑上的 <code>~/.x-engage/&lt;用户名&gt;.md</code>，保留 14 天，避免连续推荐同一个人。人设不写进文件。</p>

  <h2>文件</h2>
  <ul>
    <li><code>x-engage/SKILL.md</code>：每次运行的步骤</li>
    <li><code>x-engage/references/reply-types.md</code>：起草时才读的十种写法，中文和英文各有一个形状</li>
  </ul>
  <p>选帖时看作者体量、帖子新不新、还有没有位置说话，再按帖子选一种写法。这些判断参考了公开 skill 的做法。这里的步骤和正文是按这个仓库的约定写的。</p>
  <p>许可见 <a href="LICENSE">MIT</a>。</p>
</div>

<div id="en" lang="en">
  <h1>x-engage</h1>
  <p>An agent skill for Chinese and English users. It reads your own X account, finds Chinese or English posts worth a reply, quote, or repost, and drafts the copy you paste yourself.</p>
  <p>Ask in Chinese and the profile card and notes are Chinese. Ask in English and they are English. A Chinese post gets a Chinese draft. An English post gets an English draft.</p>

  <h2>What one run gives you</h2>
  <p>A profile card comes first: niche, languages, tone, and topics to avoid. When the niche and languages can be read from the bio and the last 90 days of posts, the same reply continues with up to 8 cards: 5 replies, 2 quote captions, and 1 plain repost. Empty fields stay empty until you fill them.</p>

  <h2>What it does not do</h2>
  <p>You post the copy yourself. The skill does not post, like, follow, or repost, and it does not write your original posts.</p>

  <h2>Install</h2>
  <p>From the root of the X-SKILLS repository:</p>
  <pre><code>mkdir -p ~/.cursor/skills
cp -R x-engage ~/.cursor/skills/x-engage</code></pre>
  <p>If your current directory is already x-engage:</p>
  <pre><code>mkdir -p ~/.cursor/skills
cp -R . ~/.cursor/skills/x-engage</code></pre>
  <p>Start a new chat after installing. The chat needs a read-only X connection.</p>

  <h2>Start</h2>
  <pre><code>养号，我的账号是 @yourhandle</code></pre>
  <p><code>找帖评论</code>, <code>起草引用</code>, and <code>reply drafts</code> also start a run. Include your handle.</p>
  <p>The profile lasts for this chat only. Edit the niche, languages, tone, or topics to avoid in your reply, and this run uses your wording. Languages default to 中文 and English.</p>

  <h2>Log</h2>
  <p>Suggested authors and posts are written to <code>~/.x-engage/&lt;handle&gt;.md</code> on your computer and kept for 14 days, so the next run does not repeat them. The profile is not saved.</p>

  <h2>Files</h2>
  <ul>
    <li><code>x-engage/SKILL.md</code>: the steps for a run</li>
    <li><code>x-engage/references/reply-types.md</code>: the ten draft shapes, read only while drafting, with one Chinese and one English example each</li>
  </ul>
  <p>Post selection uses account size, freshness, and whether you can add a line, then picks a shape for that post. Those judgments follow public skills. The steps and the copy here are written for this repo.</p>
  <p>License: <a href="LICENSE">MIT</a>.</p>
</div>
