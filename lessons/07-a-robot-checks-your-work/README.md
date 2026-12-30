# Lesson 7: A robot checks your work

**Module 4:** Let robots help · **Time:** 14 minutes · **Cost:** free · **You need:** Lesson 6, and a free [GitHub](https://github.com) account

## The idea

You have a good checklist, `check.sh`. But what if you forget to run it? Or your friend does not know about it?

Put a **robot at the gate**. Every change must pass the robot first. It never forgets, and it is never too shy to say no to the boss.

This is called **CI**, continuous integration: check every change, right away, on a fresh computer.

- **GitHub:** a home for your repo on the internet.
- **GitHub Actions:** the robot that works there.
- **Pull request (PR):** "Here is my change. May it come in?"

![The robot at the gate. A robot at a gate lets only green changes in](../../drawings/07-a-robot-checks-your-work.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 7
```

**1. Give the robot its orders.**

```bash
cd ~/bakery
mkdir -p .github/workflows
cp ~/devops-course/lessons/07-a-robot-checks-your-work/check.yml .github/workflows/
cat .github/workflows/check.yml
git add .
git commit -m "Let a robot check every change"
```

`on` says when it works. `steps` says what it does. Look: it runs **the same** `check.sh` that you run at home.

**2. Move your shop to GitHub.**

```bash
gh auth login -s workflow
gh repo create bakery --private --source=. --push
gh run watch
```

Choose **GitHub.com**, **HTTPS**, and **Login with a web browser**. Then watch the robot work.

**3. Ask to make a change.** Someone wants very cheap cakes. Make a branch:

```bash
git switch -c cheap-cakes
```

In `menu.py`, change the cake from `20` to `2`. Then ask:

```bash
git commit -am "Cheap cakes"
git push -u origin cheap-cakes
gh pr create --title "Cheap cakes" --body "Everyone loves cheap cakes."
```

**4. Watch the robot say no.**

```bash
gh pr checks --watch
```

Red! Open the pull request in your browser, and click the red cross. The robot shows the broken promise: `test_one_cake`, `2 != 20`.

**5. Fix it, and come in.** Change the cake back to `20`. This time, add a small, good change: `"tea": 2,` under the muffin.

```bash
git commit -am "Sell tea, and keep the cake price"
git push
gh pr checks --watch
gh pr merge --merge --delete-branch
```

Green. The change is in `main`, and the branch is gone.

## Safety first

The orders say `permissions: contents: read`. The robot may read our files, and nothing else. Give every helper only the power it needs.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `refusing to allow ... without workflow scope` | `gh auth refresh -s workflow`, then push again |
| `no checks reported` | The robot is waking up. Wait ten seconds |
| `Name already exists on this account` | You did this lesson before. Use another name, such as `bakery-2` |
| The robot is red, but it works at home | Did you commit every file? The robot only sees what you pushed |

## Check yourself

1. Why do we want a robot, when we already have `check.sh`?
2. What is a pull request?

<details><summary>Answers</summary>

1. People forget. The robot checks every change, every time.
2. A question: "Here is my change. May it come in?"

</details>

---

[Back: Lesson 6: Run a team of boxes](../06-run-a-team-of-boxes/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 8: Keep the keys safe](../08-keep-the-keys-safe/README.md)

Created by **Emmanuel N (Here2ServeU)**
