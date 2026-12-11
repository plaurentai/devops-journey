# 🧭 Setup Guide: Put This Repo on GitHub

Follow these once. After that, the daily routine at the bottom takes about 1 minute.

---

## Step 1 — Create a GitHub account
1. Go to <https://github.com/signup> and sign up.
2. Pick a **professional username** (recruiters will see it), e.g. `firstname-lastname`.
3. Turn on **two-factor authentication**: profile picture → **Settings** → **Password and authentication**.

## Step 2 — Install and configure Git
On macOS, open Terminal and check:

```bash
git --version
```

If it isn't installed, macOS will offer to install the Command Line Tools — accept. Then tell Git who you are (use the same email as your GitHub account, or your GitHub "noreply" email from **Settings → Emails**):

```bash
git config --global user.name "Your Name"
```

```bash
git config --global user.email "you@example.com"
```

```bash
git config --global init.defaultBranch main
```

## Step 3 — Connect your computer to GitHub with an SSH key
Generate a key (press Enter to accept the default location; set a passphrase if you like):

```bash
ssh-keygen -t ed25519 -C "you@example.com"
```

Copy the **public** key to your clipboard:

```bash
pbcopy < ~/.ssh/id_ed25519.pub
```

On GitHub: profile picture → **Settings** → **SSH and GPG keys** → **New SSH key** → give it a title (e.g. "MacBook") → paste → **Add SSH key**.

Test the connection (type `yes` if asked about the fingerprint):

```bash
ssh -T git@github.com
```

You should see: *"Hi <username>! You've successfully authenticated…"*

## Step 4 — Create the repository on github.com
1. Click the **+** icon (top right) → **New repository**.
2. **Repository name:** `devops-journey` (or `100-days-of-devops`, `devops-learning`…).
3. **Description:** "Daily log of my journey to becoming a DevOps Engineer 🚀".
4. Select **Public** — so others can see your progress.
5. ⚠️ **Do NOT** tick "Add a README", ".gitignore" or "license" — this template already has them, and an empty repo avoids a merge conflict on your first push.
6. Click **Create repository**. Keep the page open; you'll need the SSH URL, which looks like
   `git@github.com:<username>/devops-journey.git`.

## Step 5 — Push this template
In Terminal, go into the template folder (drag the folder onto the Terminal window after typing `cd ` to fill in the path):

```bash
cd path/to/devops-journey
```

```bash
chmod +x scripts/new-day.sh
```

```bash
git init
```

```bash
git add .
```

```bash
git commit -m "Initial commit: DevOps journey template"
```

```bash
git remote add origin git@github.com:<username>/devops-journey.git
```

```bash
git push -u origin main
```

Refresh the GitHub page — your README now shows as the repo's home page. 🎉

## Step 6 — Personalize
Edit `README.md`: your start date, links, and current focus. Commit and push:

```bash
git add README.md && git commit -m "Personalize README" && git push
```

---

## 🔁 Daily Routine

```bash
./scripts/new-day.sh
```

1. Open the new file under `daily-log/YYYY/MM/` and fill it in.
2. **Ask Claude to review it** before posting: *"Review today's daily log"* (or paste it). The review checks:
   - 🔐 **Secrets & private info:** keys, passwords, IPs, account IDs, internal hostnames
   - ✅ **Technical accuracy:** concepts explained correctly, commands that actually work
   - ✍️ **Clarity:** "What I Learned" written in your own words, clear enough to teach someone
   - 🧩 **Completeness:** no empty sections or leftover template placeholders
   - 📝 **Markdown & spelling:** formatting renders properly on GitHub, no typos
   - 💡 **Suggestions:** what to look into tomorrow and good resources
3. Make the fixes, then add a row to the **Daily Log** table in `README.md` (and bump the "days logged" badge).
4. Commit and push:

```bash
git add . && git commit -m "Day N: <topic>" && git push
```

**Commit message tips:** `Day 12: Docker volumes and networks`, `Project 02: add GitHub Actions pipeline`.
Each push adds a green square to your GitHub contribution graph.

---

## 🌟 Showcasing Your Projects

1. **Give real projects their own repo.** Create a new repo per project (same steps as Step 4) using `projects/_TEMPLATE/README.md` as its README. Link it from the projects table here.
2. **Pin your best repos.** On your GitHub profile → **Customize your pins** → choose up to 6 (pin this journey repo + your strongest projects).
3. **Create a profile README.** Make a public repo named **exactly your username** (e.g. `jane-doe/jane-doe`) and tick "Add a README". Its content appears at the top of your profile — put a short bio, your tech stack, and links to this repo and your top projects.
4. **Add topics to repos.** On each repo page, click ⚙️ next to **About** and add topics like `devops`, `docker`, `terraform`, `kubernetes`, `aws` — this makes them searchable.
5. **Show, don't tell.** Every project should have an architecture diagram, screenshots, and "how to run" steps. A live demo link or a short GIF is even better.
6. **Share it.** Post weekly progress on LinkedIn with a link to the repo (#100DaysOfDevOps / #LearningInPublic).

---

## 🔐 Safety Reminders
- **Never commit secrets** (AWS keys, passwords, `.env`, `.pem`, `terraform.tfstate`). The included `.gitignore` blocks common ones, but double-check with `git status` before each commit.
- If you ever push a secret by accident: **revoke/rotate it immediately** in the provider's console — deleting the commit isn't enough.
- Set a **billing alert** in your cloud account before you build anything.
