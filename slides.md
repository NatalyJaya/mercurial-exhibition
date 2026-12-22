---
theme: seriph
colorSchema: light
layout: lava-cover
title: Mercurial
info: |
  ## Mercurial Exhibition
  A free, distributed version control system: history, features, community, integrations and a live demo.
class: text-center
drawings:
  persist: false
transition: soft-rise | soft-fall
duration: 15min
---

<img src="./components/assets/mercurial.svg" class="hg-cover-logo" alt="Mercury droplet" />

# Mercurial


Nataly Jaya Salazar

<div class="abs-br m-6 text-xl">
  <a href="https://github.com/NatalyJaya/mercurial-exhibition" target="_blank" class="slidev-icon-btn">
    <carbon:logo-github />
  </a>
</div>

<!--
Hi! Today I'm presenting Mercurial, a free distributed version control system. Its command is "hg", the chemical symbol for mercury.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="toc toc-compact">
  <div class="toc-intro">
    <span class="toc-eyebrow">OVERVIEW</span>
    <h1>Contents</h1>
    <p class="toc-lead">
      From what Mercurial is to running it on your own server, ending with a live demo.
    </p>
  </div>

  <ol class="toc-list">
    <li class="toc-item">
      <span class="toc-num">01</span>
      <div>
        <h3>Introduction</h3>
        <p>What Mercurial is and the problem it solves.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">02</span>
      <div>
        <h3>Origin &amp; history</h3>
        <p>From the 2005 BitKeeper crisis to today.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">03</span>
      <div>
        <h3>Key features</h3>
        <p>Distributed model, revsets, phases and extensions.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">04</span>
      <div>
        <h3>Under the hood</h3>
        <p>Languages, the revlog and the <code>.hg</code> folder.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">05</span>
      <div>
        <h3>FOSS license &amp; community</h3>
        <p>Copyleft, governance and how the team works.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">06</span>
      <div>
        <h3>Self-hosting &amp; current state</h3>
        <p>Servers, forges and where it stands in 2026.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">07</span>
      <div>
        <h3>Integrations</h3>
        <p>What it plugs into, and what plugs into it.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">08</span>
      <div>
        <h3>Getting started &amp; demo</h3>
        <p>Install, configure, first commits, live.</p>
      </div>
    </li>
    <li class="toc-item">
      <span class="toc-num">09</span>
      <div>
        <h3>Conclusions</h3>
        <p>Verdict, my experience and references.</p>
      </div>
    </li>
  </ol>
</div>

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-split">
  <div class="hg-intro">
    <span class="hg-eyebrow">01 · INTRODUCTION</span>
    <h1>What is <span class="hg-mono">Mercurial</span>?</h1>
    <p class="hg-lead">
      A free (libre), <strong>distributed</strong> version control system (DVCS) built to be
      fast, scalable and easy to learn.
    </p>
  </div>
  <div class="hg-stack">
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:help /></span>
      <div>
        <h3>What is it?</h3>
        <p>A tool that records every change to a project as a <strong>changeset</strong>, so you can go back in time, compare versions and collaborate.</p>
      </div>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:network-3 /></span>
      <div>
        <h3>Why distributed?</h3>
        <p>Every clone is a <strong>full copy</strong> of the history. You can commit, branch and browse offline, then sync with others.</p>
      </div>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:chemistry /></span>
      <div>
        <h3>Why <code>hg</code>?</h3>
        <p><strong>Hg</strong> is the chemical symbol for mercury, so every command starts with <code>hg</code>: <code>hg commit</code>, <code>hg log</code>…</p>
      </div>
    </div>
  </div>
</div>

<!--
Category: version control. It sits in the same family as Git, and was born the same month.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

# Origin &amp; history
## Born in the same month as Git

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-split hg-split-wide">
  <div class="hg-intro">
    <span class="hg-eyebrow">02 · ORIGIN &amp; HISTORY</span>
    <h1>The BitKeeper crisis</h1>
    <p class="hg-lead">
      The Linux kernel used BitKeeper, a proprietary VCS controlled by a single
      company. In April 2005 it announced the end of the free-of-charge version. Two FOSS alternatives appeared that same month.
    </p>
  </div>
  <div class="hg-stack">
    <div class="hg-hist-top">
      <div v-click class="hg-card hg-stat">
        <span class="hg-stat-k">19 Apr 2005</span>
        <p>Mercurial is announced on the Linux kernel mailing list, about two weeks after Git.</p>
      </div>
      <div v-click class="hg-card hg-stat">
        <span class="hg-stat-k hg-stat-team"><carbon:user /> Olivia Mackall</span>
        <p>Creator of Mercurial and project lead until 2016. Known then as Matt Mackall.</p>
      </div>
    </div>
    <div v-click class="hg-vs">
      <div class="hg-vs-col">
        <span class="hg-io-k">GIT</span>
        <p>Linus Torvalds · C + shell</p>
      </div>
      <div class="hg-vs-col is-hg">
        <span class="hg-io-k">MERCURIAL</span>
        <p>Olivia Mackall · Python</p>
      </div>
    </div>
  </div>
</div>

<!--
The kernel picked Git, but Mercurial was adopted by other large projects.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-timeline">
  <span class="hg-eyebrow">02 · ORIGIN &amp; HISTORY</span>
  <h1>Twenty years of Mercurial</h1>
  <div class="hg-tl">
    <div class="hg-tl-track"><div class="hg-tl-progress" :style="{ width: Math.min($clicks, 5) / 5 * 100 + '%' }" /></div>
    <div v-click class="hg-tl-era">
      <span class="hg-tl-dot" />
      <span class="hg-tl-year">2005–08</span>
      <h3>Birth &amp; 1.0</h3>
      <p>First release in April 2005. Mozilla and OpenJDK start moving to it in 2007. Version 1.0 ships in March 2008.</p>
      <p class="hg-tl-who">Olivia Mackall · early community</p>
    </div>
    <div v-click class="hg-tl-era">
      <span class="hg-tl-dot" />
      <span class="hg-tl-year">2008–12</span>
      <h3>Wide adoption</h3>
      <p>Bitbucket hosts Mercurial repos. CPython switches in 2011. Phases arrive in 2.1 (2012).</p>
      <p class="hg-tl-who">Large FOSS projects</p>
    </div>
    <div v-click class="hg-tl-era">
      <span class="hg-tl-dot" />
      <span class="hg-tl-year">2013–19</span>
      <h3>Scaling up</h3>
      <p>Facebook adopts it for its very large repository and contributes performance work. A steering committee is created in 2016.</p>
      <p class="hg-tl-who">Facebook · Google · core team</p>
    </div>
    <div v-click class="hg-tl-era">
      <span class="hg-tl-dot" />
      <span class="hg-tl-year">2020–22</span>
      <h3>Git dominates</h3>
      <p>Bitbucket drops Mercurial (2020). In 2022, code review moves to Heptapod and 6.2 is the first Python 3 only release.</p>
      <p class="hg-tl-who">Octobus · Heptapod</p>
    </div>
    <div v-click class="hg-tl-era is-now">
      <span class="hg-tl-dot" />
      <span class="hg-tl-year">2023–now</span>
      <h3>Still maintained</h3>
      <p>Optional Rust parts, 7.x series. <code>7.2</code> adds Python 3.14; latest is <code>7.2.6</code> (Dec 2026).</p>
      <p class="hg-tl-who">Mercurial core team</p>
    </div>
  </div>
</div>

<!--
Key dates: 2005 release, 2008 1.0, 2020 Bitbucket shutdown of hg support, 2022 move to Heptapod, 2026 still shipping releases.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

# Key features
## What makes Mercurial stand out

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-overview">
  <span class="hg-eyebrow">03 · KEY FEATURES</span>
  <h1>Four ideas behind Mercurial</h1>
  <div class="hg-grid">
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon"><carbon:network-3 /></span><span class="hg-num">01</span></div>
      <h3>Distributed</h3>
      <p>Full history in every clone. Work offline, sync with <code>push</code> / <code>pull</code>.</p>
    </div>
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon"><carbon:filter /></span><span class="hg-num">02</span></div>
      <h3>Revsets</h3>
      <p>A small query language to select changesets.</p>
    </div>
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon"><carbon:security /></span><span class="hg-num">03</span></div>
      <h3>Safe history</h3>
      <p><strong>Phases</strong> protect published work. The <code>evolve</code> extension tracks rewritten drafts.</p>
    </div>
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon"><carbon:plug /></span><span class="hg-num">04</span></div>
      <h3>Extensions</h3>
      <p>A small core, extended in Python: <code>rebase</code>, <code>histedit</code>, <code>largefiles</code>…</p>
    </div>
  </div>
</div>

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">FEATURE 01 / 04</span>
  <h1>Distributed by design</h1>
  <p class="hg-lead hg-lead-center">
    Commits are local and need no network. Sharing is a separate, explicit step.
  </p>
  <div class="hg-flow">
    <div class="hg-node">
      <span class="hg-icon"><carbon:document /></span>
      <h3>working dir</h3>
      <p>Your edited files</p>
    </div>
    <span v-click="1" class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click="1" class="hg-node hg-node-accent">
      <span class="hg-icon"><carbon:data-base /></span>
      <h3>.hg/ (local)</h3>
      <p><code>hg commit</code> · full history</p>
    </div>
    <span v-click="2" class="hg-arrow"><carbon:arrows-horizontal /></span>
    <div v-click="2" class="hg-node">
      <span class="hg-icon"><carbon:cloud /></span>
      <h3>remote repo</h3>
      <p><code>hg push</code> · <code>hg pull</code></p>
    </div>
  </div>
  <div v-click="3" class="hg-term">
    <span class="hg-term-prompt">$</span> hg pull --update <span class="hg-term-dim"># like git pull, but never creates a merge commit</span>
  </div>
</div>

<!--
Note: hg pull only downloads changesets. Updating the working copy is a separate step, or --update.
-->

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-split hg-split-code">
  <div class="hg-intro">
    <span class="hg-eyebrow">FEATURE 02 / 04</span>
    <h1>Revsets &amp; templates</h1>
    <p class="hg-lead">Ask the history questions, and choose how the answer looks.</p>
    <div class="hg-syntax" :class="{ 'is-on': $clicks === 1 }">
      <code class="hg-glyph">-r</code>
      <p><strong>Revsets.</strong> Functions like <code>author()</code>, <code>date()</code>, <code>ancestors()</code>, combined with <code>and</code> / <code>or</code> / <code>::</code>.</p>
    </div>
    <div class="hg-syntax" :class="{ 'is-on': $clicks === 2 }">
      <code class="hg-glyph">-T</code>
      <p><strong>Templates.</strong> Format the output with <code>{rev}</code>, <code>{desc}</code>, <code>{phase}</code>…</p>
    </div>
  </div>
  <div class="hg-code">

```bash {all|1-5|7-9}
# my drafts from the last week, not yet pushed
$ hg log -r "author(nataly) and draft() and date('-7')"

# everything between a tag and the tip
$ hg log -r "v1.0::tip"

# custom one-line output
$ hg log -T "{rev}:{node|short} {phase} {desc|firstline}\n"
3:a1c9e2f04b7d draft Add login form
```

  </div>
</div>

<!--
Revsets work in almost every command that takes -r: log, diff, update, rebase, push...
-->

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-split hg-split-wide">
  <div class="hg-intro">
    <span class="hg-eyebrow">FEATURE 03 / 04</span>
    <h1>Phases &amp; evolve</h1>
    <p class="hg-lead">Mercurial knows which commits are safe to rewrite.</p>
  </div>
  <div class="hg-stack">
    <div class="hg-phases">
      <div v-click class="hg-phase is-secret"><span class="hg-io-k">SECRET</span><p>Never shared, not even by <code>push</code>.</p></div>
      <div v-click class="hg-phase is-draft"><span class="hg-io-k">DRAFT</span><p>Not published yet. Can still be amended or rebased.</p></div>
      <div v-click class="hg-phase is-public"><span class="hg-io-k">PUBLIC</span><p>Already published. Mercurial <strong>refuses</strong> to rewrite it.</p></div>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:renew /></span>
      <div>
        <h3>Changeset evolution</h3>
        <p>With the <code>evolve</code> extension, still in development, rewriting a commit leaves an <strong>obsolescence marker</strong> that links old → new and can be shared with teammates.</p>
      </div>
    </div>
  </div>
</div>

<!--
This is one of the strongest arguments for Mercurial: phases are part of the core, so published history is protected by the tool, not by a convention.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-split hg-split-wide">
  <div class="hg-intro">
    <span class="hg-eyebrow">FEATURE 04 / 04</span>
    <h1>Extensions</h1>
    <p class="hg-lead">A small core, turned on feature by feature in <code class="hg-inline">~/.hgrc</code>.</p>
  </div>
  <div class="hg-stack">
    <div v-click class="hg-term hg-term-block">
<div class="hg-term-dim"># ~/.hgrc</div>
<div>[extensions]</div>
<div>rebase    =  <span class="hg-term-dim"># move changesets</span></div>
<div>histedit  =  <span class="hg-term-dim"># interactive history editing</span></div>
<div>patchbomb =  <span class="hg-term-dim"># send changesets by email</span></div>
<div>largefiles = <span class="hg-term-dim"># track large binary files</span></div>
<div>evolve    =  <span class="hg-term-dim"># pip install hg-evolve</span></div>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:logo-python /></span>
      <div>
        <h3>Write your own</h3>
        <p>An extension is a Python module that can add commands, wrap existing ones or register hooks.</p>
      </div>
    </div>
  </div>
</div>

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">04 · UNDER THE HOOD</span>
  <h1>Written in three languages</h1>
  <div class="hg-langs">
    <span><carbon:logo-python /> Python · most of the code</span>
    <span><carbon:code /> C · hot paths</span>
    <span><carbon:tool-kit /> Rust · optional, growing</span>
  </div>
  <div class="hg-io">
    <div class="hg-io-col">
      <span class="hg-io-k">PYTHON</span>
      <div v-click="1" class="hg-card hg-io-item">
        <span class="hg-icon"><carbon:terminal /></span>
        <div>
          <h3>Commands &amp; extensions</h3>
          <p>CLI, protocols, hgweb. Easy to read and extend.</p>
        </div>
      </div>
    </div>
    <div class="hg-io-mid">
      <span class="hg-arrow"><carbon:arrow-right /></span>
      <div v-click="2" class="hg-node hg-node-accent hg-io-core">
        <span class="hg-icon"><carbon:data-structured /></span>
        <h3>revlog</h3>
      </div>
      <span class="hg-arrow"><carbon:arrow-left /></span>
    </div>
    <div class="hg-io-col">
      <span class="hg-io-k">C + RUST</span>
      <div v-click="3" class="hg-card hg-io-item">
        <span class="hg-icon"><carbon:flash /></span>
        <div>
          <h3>Speed-critical parts</h3>
          <p>Diffs and parsing in C. Optional Rust speeds up <code>status</code> and more; <code>rhg</code> is an experimental pure-Rust version.</p>
        </div>
      </div>
    </div>
  </div>
  <p v-click="4" class="hg-lead hg-lead-center hg-mt">
    <strong>revlog</strong>: each file is stored as a base version plus compressed deltas, so any revision is rebuilt with few reads.
  </p>
</div>

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-split hg-split-wide">
  <div class="hg-intro">
    <span class="hg-eyebrow">04 · UNDER THE HOOD</span>
    <h1>Inside the <span class="hg-mono">.hg</span> folder</h1>
    <p class="hg-lead">
      A repository is just a folder. Three kinds of revlog describe the whole history.
    </p>
  </div>
  <div class="hg-stack">
    <div v-click class="hg-tree">
      <p class="hg-tree-root"><carbon:folder /> my-project/.hg/</p>
      <p><span class="hg-tree-br">├─</span> hgrc <span class="hg-tree-note">repo config · paths</span></p>
      <p><span class="hg-tree-br">├─</span> dirstate <span class="hg-tree-note">state of the working dir</span></p>
      <p><span class="hg-tree-br">└─</span> store/</p>
      <p class="is-hl"><span class="hg-tree-br">&nbsp;&nbsp;&nbsp;├─</span> 00changelog.i <span class="hg-tree-note">one entry per changeset</span></p>
      <p class="is-hl"><span class="hg-tree-br">&nbsp;&nbsp;&nbsp;├─</span> 00manifest.i <span class="hg-tree-note">file list of each changeset</span></p>
      <p class="is-hl"><span class="hg-tree-br">&nbsp;&nbsp;&nbsp;└─</span> data/*.i <span class="hg-tree-note">one revlog per tracked file</span></p>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:flow /></span>
      <div>
        <h3>changelog → manifest → filelog</h3>
        <p>Each changeset points to a manifest, which points to the right revision of every file. Revisions are identified by SHA-1 hashes.</p>
      </div>
    </div>
  </div>
</div>

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-split hg-split-wide">
  <div class="hg-intro">
    <span class="hg-eyebrow">05 · FOSS LICENSE</span>
    <h1>Free software under the GPL</h1>
    <p class="hg-lead">Strong copyleft, public repository, open development.</p>
  </div>
  <div class="hg-stack">
    <div v-click class="hg-card hg-license">
      <span class="hg-icon"><carbon:certificate /></span>
      <div>
        <p class="hg-license-k">GPL-2.0 <span>or later (since 2010)</span></p>
        <p>Use it for anything, <strong>commercial and private code included</strong>. Copyleft: if you distribute a modified Mercurial or an extension, it must keep the same license and offer its source code.</p>
      </div>
    </div>
    <div v-click class="hg-tree">
      <p class="hg-tree-root"><carbon:data-base /> foss.heptapod.net/mercurial/mercurial-devel <span class="hg-tree-note">development</span></p>
      <p><span class="hg-tree-br">├─</span> mercurial/ <span class="hg-tree-note">core · Python</span></p>
      <p><span class="hg-tree-br">├─</span> hgext/ <span class="hg-tree-note">bundled extensions</span></p>
      <p class="is-hl"><span class="hg-tree-br">├─</span> rust/ <span class="hg-tree-note">hg-core · rhg</span></p>
      <p><span class="hg-tree-br">└─</span> tests/ <span class="hg-tree-note">test suite</span></p>
    </div>
    <p v-click class="hg-note">Also at <code>repo.mercurial-scm.org/hg</code>, served by Mercurial's own web interface.</p>
  </div>
</div>

<!--
The license applies to Mercurial itself, never to the code you version with it.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">05 · COMMUNITY</span>
  <h1>How the team works together</h1>
  <div class="hg-flow hg-flow-5">
    <div v-click="1" class="hg-node hg-node-sm">
      <span class="hg-icon"><carbon:warning-alt /></span>
      <h3>Issue</h3>
      <p>Bug or feature request, tracked on Heptapod</p>
    </div>
    <span v-click="2" class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click="2" class="hg-node hg-node-sm">
      <span class="hg-icon"><carbon:pull-request /></span>
      <h3>Merge request</h3>
      <p>On Heptapod (preferred), or a patch by email</p>
    </div>
    <span v-click="3" class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click="3" class="hg-node hg-node-sm">
      <span class="hg-icon"><carbon:checkmark-outline /></span>
      <h3>CI</h3>
      <p>Automated tests must pass before merging</p>
    </div>
    <span v-click="4" class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click="4" class="hg-node hg-node-sm hg-node-accent">
      <span class="hg-icon"><carbon:user-multiple /></span>
      <h3>Review</h3>
      <p>Reviewers give feedback, accept it and merge it</p>
    </div>
  </div>
  <div v-click="5" class="hg-channels">
    <div>
      <span class="hg-io-k">TALK</span>
      <p><carbon:email /> mercurial@ · mercurial-devel@ mailing lists</p>
      <p><carbon:chat /> Matrix (main channel) and IRC</p>
    </div>
    <div>
      <span class="hg-io-k">GOVERNANCE</span>
      <p><carbon:user-multiple /> Steering committee, since 2016</p>
      <p><carbon:certificate /> Parent nonprofit: Software Freedom Conservancy</p>
    </div>
    <div>
      <span class="hg-io-k">BUSINESS MODEL</span>
      <p><carbon:enterprise /> Octobus, a support seller: paid support and training</p>
    </div>
  </div>
</div>

<!--
Heptapod is a friendly fork of GitLab that speaks Mercurial. Before 2022 code review was done on Phabricator, now a static archive.
Business model seen in class: Octobus is a support seller (commercial support and training).
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

# Self-hosting &amp; current state
## Your own server, your own rules

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">06 · SELF-HOSTING</span>
  <h1>From one command to a full forge</h1>
  <div class="hg-stages">
    <div v-click class="hg-card hg-stage">
      <div class="hg-card-top"><span class="hg-icon"><carbon:laptop /></span><span class="hg-num">QUICK</span></div>
      <div class="hg-cmds">
        <p><span class="hg-term-prompt">$</span>hg serve</p>
      </div>
      <p>Built-in web server on port <code>8000</code>. Browse history and let others <code>hg clone</code>. For quick sharing: it has no access control.</p>
    </div>
    <span v-click class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click class="hg-card hg-stage">
      <div class="hg-card-top"><span class="hg-icon"><carbon:server-proxy /></span><span class="hg-num">SERVER</span></div>
      <div class="hg-cmds">
        <p><span class="hg-term-prompt">$</span>hgweb.wsgi</p>
      </div>
      <p><strong>hgweb</strong> behind nginx or Apache, plus SSH access. Ships with Mercurial.</p>
    </div>
    <span v-click class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click class="hg-card hg-stage hg-stage-accent">
      <div class="hg-card-top"><span class="hg-icon"><carbon:application-web /></span><span class="hg-num">FORGE</span></div>
      <ul class="hg-mini">
        <li><b>Heptapod</b> GitLab fork · MRs · CI</li>
        <li><b>SCM-Manager</b> hg + Git + SVN</li>
        <li><b>Kallithea</b> · <b>RhodeCode</b></li>
        <li><b>sourcehut</b> hg.sr.ht</li>
      </ul>
    </div>
  </div>
</div>

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-split hg-split-wide">
  <div class="hg-intro">
    <span class="hg-eyebrow">06 · CURRENT STATE</span>
    <h1>Still alive, in a smaller niche</h1>
    <p class="hg-lead">
      Git is the dominant product, but Mercurial is still maintained and
      newer tools have taken ideas from it.
    </p>
  </div>
  <div class="hg-stack">
    <div class="hg-hist-top">
      <div v-click class="hg-card hg-stat">
        <span class="hg-stat-k">7.2.6</span>
        <p>Latest release, Dec 2026: a security fix release. The 7.2 series started in Jan 2026.</p>
      </div>
      <div v-click class="hg-card hg-stat">
        <span class="hg-stat-k hg-stat-team"><carbon:renew /> Active</span>
        <p>New releases through 2026, Rust work and Python 3.14 support.</p>
      </div>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:arrow-right /></span>
      <div>
        <h3>Who moved away</h3>
        <p>Python (2017), OpenJDK (2020), nginx (2024) and Firefox (2025) moved to Git. Bitbucket removed Mercurial support in 2020.</p>
      </div>
    </div>
    <div v-click class="hg-card">
      <span class="hg-icon"><carbon:idea /></span>
      <div>
        <h3>Its legacy</h3>
        <p>Meta's <strong>Sapling</strong> started as a Mercurial extension, and <strong>Jujutsu</strong> took the idea of revsets from it. Google used it as a front-end to its <strong>Piper</strong> repository.</p>
      </div>
    </div>
  </div>
</div>

<!--
Honest view: it's a niche tool today, but it's still maintained and gets security fixes.
-->

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">07 · INTEGRATIONS</span>
  <h1>Plugs in, and plugs into</h1>
  <div class="hg-grid hg-grid-2">
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon"><carbon:plug /></span><span class="hg-num">TOOLS MERCURIAL INTEGRATES</span></div>
      <ul class="hg-mini">
        <li><b>hg-git</b> push and pull to GitHub / GitLab</li>
        <li><b>Hooks</b> run scripts on commit, push, pull</li>
        <li><b>Merge tools</b> meld, kdiff3, Beyond Compare, vimdiff</li>
        <li><b>Subrepos</b> embed Git or SVN repos</li>
        <li><b>hg convert</b> import from Git, SVN, CVS, Bazaar…</li>
      </ul>
    </div>
    <div v-click class="hg-card hg-card-col hg-stage-accent">
      <div class="hg-card-top"><span class="hg-icon"><carbon:connect /></span><span class="hg-num">TOOLS THAT INTEGRATE MERCURIAL</span></div>
      <ul class="hg-mini">
        <li><b>TortoiseHg</b> graphical interface, includes <code>hg</code></li>
        <li><b>IDEs</b> JetBrains (Marketplace plugin), VS Code extensions</li>
        <li><b>CI</b> Jenkins plugin, Buildbot, Heptapod CI</li>
        <li><b>Forges</b> Heptapod, SCM-Manager, sourcehut</li>
        <li><b>Python API</b> <code>hglib</code> via the command server</li>
      </ul>
    </div>
  </div>
</div>

<!--
hg-git is the bridge that lets you use Mercurial on your machine while the team uses GitHub.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">08 · GETTING STARTED</span>
  <h1>Up and running in three steps</h1>
  <div class="hg-stages hg-stages-start">
    <div v-click class="hg-card hg-stage">
      <div class="hg-card-top"><span class="hg-icon"><carbon:download /></span><span class="hg-num">01 · INSTALL</span></div>
      <div class="hg-cmds">
        <p><span class="hg-term-prompt">$</span>brew install mercurial</p>
        <p><span class="hg-term-prompt">$</span>sudo apt install mercurial</p>
        <p><span class="hg-term-prompt">$</span>pipx install mercurial</p>
      </div>
      <p>Windows: <strong>TortoiseHg</strong> installer (includes <code>hg</code>).</p>
    </div>
    <span v-click class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click class="hg-card hg-stage">
      <div class="hg-card-top"><span class="hg-icon"><carbon:settings /></span><span class="hg-num">02 · CONFIGURE</span></div>
      <div class="hg-cmds">
        <p><span class="hg-term-dim"># ~/.hgrc</span></p>
        <p>[ui]</p>
        <p>username = Nataly &lt;nataly@example.com&gt;</p>
      </div>
      <p>Check it with <code>hg config ui.username</code> and <code>hg version</code>.</p>
    </div>
    <span v-click class="hg-arrow"><carbon:arrow-right /></span>
    <div v-click class="hg-card hg-stage hg-stage-accent">
      <div class="hg-card-top"><span class="hg-icon"><carbon:play /></span><span class="hg-num">03 · USE IT</span></div>
      <div class="hg-cmds">
        <p><span class="hg-term-prompt">$</span>hg init my-project</p>
        <p><span class="hg-term-prompt">$</span>hg add</p>
        <p><span class="hg-term-prompt">$</span>hg commit -m "First"</p>
        <p><span class="hg-term-prompt">$</span>hg log -G</p>
      </div>
      <p>No staging area: <code>commit</code> takes every change in tracked files.</p>
    </div>
  </div>
</div>

---
layout: lava-cover
transition: soft-rise | soft-fall
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">08 · GETTING STARTED</span>
  <h1>Coming from Git?</h1>
  <table class="hg-table">
    <thead><tr><th>Task</th><th>Git</th><th class="is-rd">Mercurial</th></tr></thead>
    <tbody>
      <tr v-click><th>Save a change</th><td><code>git add -A &amp;&amp; git commit</code></td><td class="is-rd"><code>hg commit -A</code></td></tr>
      <tr v-click><th>Get changes</th><td><code>git fetch</code></td><td class="is-rd"><code>hg pull</code></td></tr>
      <tr v-click><th>Switch version</th><td><code>git checkout / switch</code></td><td class="is-rd"><code>hg update</code></td></tr>
      <tr v-click><th>Undo a commit</th><td><code>git revert</code></td><td class="is-rd"><code>hg backout</code></td></tr>
      <tr v-click><th>Fix last commit</th><td><code>git commit --amend</code></td><td class="is-rd"><code>hg commit --amend</code></td></tr>
      <tr v-click><th>Lightweight branch</th><td><code>git branch</code></td><td class="is-rd"><code>hg bookmark</code></td></tr>
      <tr v-click><th>See the graph</th><td><code>git log --graph</code></td><td class="is-rd"><code>hg log -G</code></td></tr>
    </tbody>
  </table>
  <p v-click class="hg-note">Careful: <code>hg branch</code> is a <strong>permanent</strong> named branch, stored in its changesets.</p>
</div>

---
layout: lava-cover
transition: zoom-in | zoom-out
class: h1-gradient
---

# Hands-on
## Live demo: a tiny team project

<!--
Demo script: demo/README.md. Run demo/setup.sh first if you want a ready-made repo.
-->

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

# Conclusions
## Verdict and my experience

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="hg-feature">
  <span class="hg-eyebrow">09 · CONCLUSIONS</span>
  <h1>Verdict</h1>
  <div class="hg-grid hg-grid-2">
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon hg-icon-ok"><carbon:thumbs-up /></span><span class="hg-num">ADVANTAGES</span></div>
      <p>Simple, consistent commands · safe history with phases · powerful revsets · easy to extend in Python · used at very large scale (Facebook) · FOSS and self-hostable.</p>
    </div>
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon hg-icon-ko"><carbon:thumbs-down /></span><span class="hg-num">LIMITATIONS</span></div>
      <p>Smaller community than Git · few public hosting services (not GitHub or Bitbucket) · fewer integrations · <code>evolve</code> is an extension still in development.</p>
    </div>
    <div v-click class="hg-card hg-card-col">
      <div class="hg-card-top"><span class="hg-icon"><carbon:face-satisfied /></span><span class="hg-num">MY EXPERIENCE</span></div>
      <p>Personally, I hadn't heard about Mercurial before because I was already comfortable using Git. However, it seems like a good alternative, with only a few differences compared to Git. I chose it because it caught my attention and I wanted to learn more about it.</p>
    </div>
    <div v-click class="hg-card hg-card-col hg-stage-accent">
      <div class="hg-card-top"><span class="hg-icon"><carbon:recommend /></span><span class="hg-num">I'D RECOMMEND IT FOR</span></div>
      <p>Teaching version control · teams that self-host and want safe history · existing Mercurial projects. For FOSS projects on GitHub, Git (or <strong>hg-git</strong>) is the practical choice.</p>
    </div>
  </div>
</div>

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="biblio biblio-dense">
  <div class="biblio-intro">
    <span class="biblio-eyebrow">REFERENCES</span>
    <h1>Bibliography</h1>
    <p class="biblio-lead">
      Sources and further reading used throughout this presentation.
    </p>
  </div>
  <ol class="biblio-list">
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>Mercurial SCM</em> [Official website].</p>
      <a class="biblio-url" href="https://www.mercurial-scm.org" target="_blank" rel="noreferrer">https://www.mercurial-scm.org</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>Release notes</em>.</p>
      <a class="biblio-url" href="https://www.mercurial-scm.org/relnotes" target="_blank" rel="noreferrer">https://www.mercurial-scm.org/relnotes</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>mercurial-devel</em> [Heptapod repository].</p>
      <a class="biblio-url" href="https://foss.heptapod.net/mercurial/mercurial-devel" target="_blank" rel="noreferrer">https://foss.heptapod.net/mercurial/mercurial-devel</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>Contributing to Mercurial through Heptapod</em> [Wiki].</p>
      <a class="biblio-url" href="https://wiki.mercurial-scm.org/Heptapod" target="_blank" rel="noreferrer">https://wiki.mercurial-scm.org/Heptapod</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">O'Sullivan, B. (2009). <em>Mercurial: The Definitive Guide</em>. O'Reilly.</p>
      <a class="biblio-url" href="https://book.mercurial-scm.org" target="_blank" rel="noreferrer">https://book.mercurial-scm.org</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">Wikipedia contributors. <em>Mercurial</em>.</p>
      <a class="biblio-url" href="https://en.wikipedia.org/wiki/Mercurial" target="_blank" rel="noreferrer">https://en.wikipedia.org/wiki/Mercurial</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">Wikipedia contributors. <em>BitKeeper</em>.</p>
      <a class="biblio-url" href="https://en.wikipedia.org/wiki/BitKeeper" target="_blank" rel="noreferrer">https://en.wikipedia.org/wiki/BitKeeper</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>About Mercurial</em> [License and languages].</p>
      <a class="biblio-url" href="https://www.mercurial-scm.org/about" target="_blank" rel="noreferrer">https://www.mercurial-scm.org/about</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>Community</em> and <em>Steering Committee</em>.</p>
      <a class="biblio-url" href="https://www.mercurial-scm.org/steering-committee.html" target="_blank" rel="noreferrer">https://www.mercurial-scm.org/steering-committee.html</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">The Mercurial Project. <em>Changeset Evolution</em> [Documentation].</p>
      <a class="biblio-url" href="https://www.mercurial-scm.org/doc/evolution/" target="_blank" rel="noreferrer">https://www.mercurial-scm.org/doc/evolution/</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite"><em>The Architecture of Open Source Applications</em>, vol. 1: Mercurial.</p>
      <a class="biblio-url" href="https://www.aosabook.org/en/v1/mercurial.html" target="_blank" rel="noreferrer">https://www.aosabook.org/en/v1/mercurial.html</a>
    </li>
    <li class="biblio-item">
      <p class="biblio-cite">Meta Engineering (2022). <em>Sapling: Source control that's user-friendly and scalable</em>.</p>
      <a class="biblio-url" href="https://engineering.fb.com/2022/11/15/open-source/sapling-source-control-scalable/" target="_blank" rel="noreferrer">https://engineering.fb.com/2022/11/15/open-source/sapling-source-control-scalable/</a>
    </li>
  </ol>
</div>

---
layout: lava-cover
transition: fade-out
class: h1-gradient
---

<div class="concl">
  <div class="concl-intro">
    <span class="concl-eyebrow">AI DISCLOSURE</span>
    <h1>How I used AI</h1>
    <p class="concl-lead">AI assistance in creating the presentation.</p>
   
  </div>
  <ol class="concl-list">
    <li v-click class="concl-item">
      <span class="concl-num">01</span>
      <div>
        <h3>Create · Claude Code</h3>
        <p>Generated the slides in Slidev and supervised the demo.</p>
      </div>
    </li>
    <li v-click class="concl-item">
      <span class="concl-num">02</span>
      <div>
        <h3>Understand · ChatGPT (free model)</h3>
        <p>Explained concepts and information from the internet in simpler words.</p>
      </div>
    </li>
    <li v-click class="concl-item">
      <span class="concl-num">03</span>
      <div>
        <h3>My part</h3>
        <p>Choosing the tool, making the script and notes and giving my own opinion of Mercurial.</p>
      </div>
    </li>
  </ol>
</div>

<!--
I used Claude to generate the presentation and the free version of ChatGPT to understand concepts I found on the internet. AI can make mistakes, so the sources are listed in the bibliography.
-->

---
layout: lava-cover
transition: zoom-in | zoom-out
class: h1-gradient
---

<img src="./components/assets/mercurial.svg" class="hg-cover-logo hg-cover-logo-sm" alt="Mercury droplet" />

# Thank you!
## Questions?
