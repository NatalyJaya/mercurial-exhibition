# Mercurial live demo (≈4 min)

Requirements: Mercurial installed (`brew install mercurial`, `sudo apt install mercurial` or `pipx install mercurial`) and a username in `~/.hgrc`:

```ini
[ui]
username = Nataly <nataly@example.com>
```

Run everything inside a scratch folder (for example `/tmp/hg-demo`). `setup.sh` builds part 1 automatically if you'd rather not type it live.

## Part 1 — create, commit, branch and merge

```bash
hg init recipes && cd recipes
echo "# Recipes" > README.md
hg add README.md
hg commit -m "Start recipe book"

hg bookmark pasta              # lightweight branch (like a git branch)
echo "Carbonara" > pasta.md
hg commit -A -m "Add carbonara"
hg update 0                    # back to the start

echo "Gazpacho" > soup.md
hg commit -A -m "Add gazpacho" # creates a second head
hg merge pasta
hg commit -m "Merge pasta"

hg log -G -T "{rev} {phase} {desc} {bookmarks}\n"
hg log -r "file('*.md') and draft()"
hg serve                       # open http://localhost:8000
```

Talking points: no staging area, `-A` adds new files, everything is **draft**, `@` marks the working-directory parent.

## Part 2 — share and rewrite history safely

In a **second terminal** (keep `hg serve` running), from inside `recipes/`:

```bash
hg clone http://localhost:8000 ../teammate
hg -R ../teammate phase -r tip     # public: it came from a publishing repo

echo "More salt" >> soup.md
hg commit -m "Salt gazpacho"
hg commit --amend -m "Add salt"    # draft: rewriting is allowed
hg phase -r .                      # draft

hg push ../teammate                # now it is public
hg commit --amend -m "Add salt!"   # abort: cannot amend public changesets
```

Talking point: phases stop you from rewriting history other people already have.

## Clean up

```bash
cd .. && rm -rf recipes teammate
```
