# Getting Started with TASA Reports

**For first-time contributors who have never written code before.**

This guide takes you from a blank computer to a working interactive chart in your browser. Follow every step in order. If something doesn't work, take a screenshot and send it to the team — nothing here can break your computer.

---

## What You'll End Up With

By the end of this guide:
- VS Code (a free text editor for code) is installed on your computer
- Claude Code (your AI coding assistant) is set up inside VS Code
- The TASA Reports project is on your computer
- You can open any report in your browser and see the live chart

Total time: **20–30 minutes** (mostly waiting for downloads).

---

## Step 1 — Download and Install VS Code

**VS Code** is a free program made by Microsoft. Think of it like Microsoft Word, but for code and project files. Everyone on the team uses it. It's where you'll do all your work.

**1.1 — Go to the download page**

Open your web browser (Chrome, Safari, Edge — any of them) and go to:

> **https://code.visualstudio.com**

You'll see a blue download button in the middle of the page. It should already say the right version for your computer (Mac or Windows).

**1.2 — Download the installer**

Click the big blue button. A file will download — it'll appear in your Downloads folder or at the bottom of your browser window.

- On **Mac**, the file will be called something like `VSCode-darwin-universal.zip`
- On **Windows**, it will be called something like `VSCodeSetup-x64-1.xx.x.exe`

**1.3 — Install it**

**On Mac:**
1. Find the downloaded file in your Downloads folder
2. Double-click the `.zip` file — it extracts automatically and creates a file called `Visual Studio Code`
3. Drag `Visual Studio Code` into your **Applications** folder (the same place as your other apps)
4. Open your Applications folder and double-click `Visual Studio Code` to launch it
5. If Mac asks "Are you sure you want to open this app downloaded from the internet?" — click **Open**

**On Windows:**
1. Find the downloaded `.exe` file in your Downloads folder
2. Double-click it to run the installer
3. Click through the setup wizard — keep all the default settings and click **Next** each time
4. On the final screen, click **Finish**
5. VS Code will open automatically

**What you should see:**

VS Code opens to a **Welcome** tab with a dark or light background and some links in the middle. That's it — you're in.

> **If VS Code asks you to choose a theme:** Pick whichever you prefer (Dark or Light). It doesn't affect how anything works.

---

## Step 2 — Install the Claude Code Extension and Sign In

**Claude Code** is the AI assistant that will help you write your report. It lives inside VS Code as an **extension** — a small add-on that gives VS Code new abilities.

**2.1 — Open the Extensions panel**

Look at the left side of VS Code. You'll see a column of icons — a file icon, a search icon, a git icon, and others. Click the one that looks like **four small squares** (the Extensions icon). It's usually the fifth icon down.

A panel opens on the left side titled "Extensions: Marketplace".

**2.2 — Search for Claude Code**

You'll see a search box at the top of the panel that says "Search Extensions in Marketplace". Click it and type:

> **Claude Code**

Press Enter. The first result should be "Claude Code" by Anthropic. You'll see the Anthropic logo next to it.

**2.3 — Install it**

Click the blue **Install** button next to "Claude Code". Wait a few seconds. The button will change to show a gear icon — that means it's installed.

**2.4 — Open Claude Code**

After installation, look at the left sidebar again. A new icon will appear — it looks like a small diamond `◆`. Click it.

A panel opens. It will ask you to sign in.

**2.5 — Sign in**

Click the **Sign in to Claude.ai** button (or similar — the exact wording may vary). This opens your web browser to the Claude login page.

Sign in with the **Claude account** that was shared with you by the TASA team. If you don't have one yet, ask Brian — you need this before you can continue.

Once you sign in, your browser will show a confirmation message and VS Code will show that you're connected. You'll see Claude Code ready to chat on the left side of VS Code.

> **You're now connected to your AI coding assistant.** From this point on, you can type questions and requests to Claude Code directly in VS Code, and it will write code for you, explain things, and help you build your report.

---

## Step 3 — Get the Project onto Your Computer

The TASA Reports project lives on GitHub — an online platform where the team stores and shares code. You need to download a copy to your computer. This is called **cloning**.

**3.1 — Accept the GitHub invitation**

Brian will send you an email invitation to join the `TASA-Analytics` organization on GitHub. Check your email and click **Accept invitation**. You'll be taken to GitHub.

If you don't have a GitHub account yet, you'll be asked to create one first. Use your work email and choose a free account.

**3.2 — Clone the repository using VS Code**

Back in VS Code, press these keys at the same time:

- **Mac:** `Command` + `Shift` + `P`
- **Windows:** `Ctrl` + `Shift` + `P`

A bar appears at the top of the screen. Type:

> **Git: Clone**

Select the option that says "Git: Clone" from the dropdown. Press Enter.

It now asks for a **repository URL**. Type (or paste) this exactly:

> **https://github.com/TASA-Analytics/tasa-reports.git**

Press Enter.

A file picker opens asking where you want to save the project. Choose a location that's easy to find — your **Desktop** or **Documents** folder works well. Click **Select Repository Location** (Mac) or **Select as Repository Destination** (Windows).

VS Code will download the project. You'll see a small progress indicator in the bottom-left corner. It takes a few seconds.

When it's done, VS Code will ask: **"Would you like to open the cloned repository?"** — click **Open**.

**What you should see:**

The left panel (Explorer) now shows a list of files and folders. You'll see things like `CLAUDE.md`, `README.md`, `data/`, `reports/`, and `docs/`. That's the TASA Reports project on your computer.

> **Tip:** If VS Code asks you "Do you trust the authors of this folder?" — click **Yes, I trust the authors**. This is required for extensions to work properly.

---

## Step 4 — Tell Git Who You Are

**Git** is a system that tracks every change made to the project. Every time you save a change, it records your name and email alongside it so the team knows who did what. You only do this setup once — git remembers it forever.

**4.1 — Open the terminal**

Inside VS Code, click the **Terminal** menu at the very top of the screen, then click **New Terminal**.

A panel opens at the bottom of VS Code. This is the **terminal** — a text interface where you can type commands directly to your computer. It looks intimidating but you'll only use it for two lines.

You'll see a prompt that looks something like this:
```
briankrohn@Brians-MacBook ~ %
```
or on Windows:
```
C:\Users\YourName>
```

That blinking cursor means it's ready for you to type.

**4.2 — Set your name**

Click in the terminal panel and type this command. Replace `Your Name` with your actual first and last name, keeping the quotes:

```
git config --global user.name "Your Name"
```

Press **Enter**.

Nothing visible happens — that's correct. Git saved your name silently.

**4.3 — Set your email**

Now type this, replacing `you@example.com` with the email you used for GitHub:

```
git config --global user.email "you@example.com"
```

Press **Enter**.

**4.4 — Verify it worked (optional)**

Type this and press Enter:

```
git config --global user.name
```

It should print your name back to you. If it does, you're all set.

> **Why does this matter?** Every time you save your work to the shared project (called a "commit"), git stamps it with your name. This lets the team see who contributed what and makes it easy to give credit.

---

## Step 5 — Install Live Server

When you open an HTML file directly from your computer, your browser treats it as a local file — and certain features (like loading data from another file) are blocked for security reasons. **Live Server** gets around this by running a tiny local web server on your computer, the same way a real website works.

**5.1 — Go back to Extensions**

Click the Extensions icon in the left sidebar (the four squares), just like you did in Step 2.

**5.2 — Search for Live Server**

In the search box, type:

> **Live Server**

The first result should be "Live Server" by **Ritwick Dey**. Make sure you pick this one specifically — it has millions of downloads.

**5.3 — Install it**

Click **Install**. Wait a moment for it to finish.

You'll know it's installed when you see a small "Go Live" button appear in the **bottom-right corner** of VS Code's status bar (the colored strip at the very bottom of the window).

That's it — Live Server is ready.

---

## Step 6 — Open Your First Report

You now have everything set up. Let's open the starter report and see the chart in your browser.

**6.1 — Find the report file**

In the left panel (Explorer), click the arrow next to the `reports` folder to expand it. Then expand `carbon-weight-of-a-dollar`. You'll see a file called `index.html`.

**6.2 — Open it in the editor**

Click `index.html` once to open it. You'll see a screen full of code. Don't worry about what any of it means — you don't need to read it.

**6.3 — Launch it with Live Server**

Right-click on the `index.html` file in the Explorer panel (left side). In the menu that appears, click **"Open with Live Server"**.

Your default web browser will open automatically and navigate to an address like:
```
http://127.0.0.1:5500/reports/carbon-weight-of-a-dollar/
```

**What you should see:**

A dark page with a TASA header, a dropdown menu labeled "Filter by industry group:", and a horizontal bar chart showing industries ranked by carbon emissions intensity. Hovering over any bar shows the exact values for Scope 1, Scope 2, and Scope 3.

**The chart is live.** If you change the code in VS Code, the browser will automatically refresh and show the update. This is how you'll build your own report.

> **If the browser opens but the chart is blank or shows an error:**
>
> The most common cause is that the page was opened as a file (starting with `file://`) instead of through Live Server (starting with `http://`). Check the address bar — if it starts with `file://`, close the tab and try Step 6.3 again by right-clicking in the Explorer panel, not from inside the code editor.

---

## You're Ready

You now have:

- [x] VS Code installed
- [x] Claude Code connected and signed in
- [x] The TASA Reports project on your computer
- [x] Git configured with your name and email
- [x] Live Server working
- [x] The starter report running in your browser

**Next:** Open `docs/REPORT_BRIEF.md` in VS Code to choose your story and get the starter prompt for building your own report.

The Report Brief will tell you exactly what to type into Claude Code to get your chart built. You don't need to write any code yourself — Claude Code does that part. Your job is to describe what you want and iterate until it looks right.

---

## Quick Help Reference

| Problem | What to do |
|---------|-----------|
| Chart is blank in browser | Make sure you opened via Live Server (right-click → Open with Live Server), not directly as a file |
| "Repository not found" when cloning | Make sure you accepted the GitHub invitation in your email first |
| Claude Code won't sign in | Ask Brian to verify your account has been added to the TASA Claude workspace |
| Terminal won't open | Click Terminal menu at the top of VS Code → New Terminal |
| Can't find the Extensions icon | Look at the left sidebar — it's the icon that looks like four squares, usually 5th from top |

---

*Questions? Ask Flux (Claude Code) directly — type anything in the Claude Code panel. Or reach out to Brian.*
