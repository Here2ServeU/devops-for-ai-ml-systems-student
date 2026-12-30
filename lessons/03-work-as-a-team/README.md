# Lesson 3: Work as a team

**Module 2:** Work without fear · **Time:** 10 minutes · **Cost:** free · **You need:** Lesson 2

## The idea

You want to try muffins. But the shop is open, and you must not spoil the real recipe book.

So you make a **copy** of the book, and try things there. If the muffins are good, you put the new page in the real book. If not, you throw the copy away.

- **Branch:** your own copy, where you can try things.
- **main:** the real book. It should always work.
- **Merge:** put the new page in the real book.
- **Conflict:** two people changed the same line. Git asks a person to choose.

![Two copies of the recipe. A branch leaves main and comes back, and two people want a different cookie price](../../drawings/03-work-as-a-team.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 3
```

**1. Make your own copy.**

```bash
cd ~/bakery
git switch -c muffins
```

**2. Try something there.** Open `menu.py`. Under the pie, add:

```python
    "muffin": 3,
```

Save it, and take a photo:

```bash
git commit -am "Add muffins"
```

**3. Look at the real book.**

```bash
git switch main
cat menu.py
```

No muffins! `main` did not change.

**4. Merge.**

```bash
git merge muffins
git branch -d muffins
cat menu.py
```

Now everybody can buy a muffin. We do not need the copy any more, so `-d` deletes the branch.

## Break it, then fix it: two people, one line

You think cookies should cost 4. Make a branch first:

```bash
git switch -c cookie-price
```

In `menu.py`, change the cookie from `2` to `4`. Save the file, and commit:

```bash
git commit -am "Cookies cost 4"
```

At the same time, your friend changes the same line on `main`:

```bash
bash ~/devops-course/lessons/03-work-as-a-team/friend.sh
git merge cookie-price
```

```text
CONFLICT (content): Merge conflict in menu.py
```

Git will not guess who is right. Open `menu.py`:

```text
<<<<<<< HEAD
    "cookie": 3,
=======
    "cookie": 4,
>>>>>>> cookie-price
```

The top is your friend's line. The bottom is yours. Talk about it! You agree on 3. **Fix it:** delete all five lines, and write one:

```python
    "cookie": 3,
```

```bash
git commit -am "Agree on the cookie price"
git branch -d cookie-price
```

## Safety first

Small branches make small conflicts. Merge every day or two, and do not wait for a month.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `Your local changes would be overwritten` | Save first: `git commit -am "..."` |
| `already exists` after `switch -c` | The branch is there: `git switch cookie-price` |
| `Already up to date` and no conflict | You did not commit your price of 4 on the branch. Start the step again |
| You are lost in the middle of a merge | `git merge --abort` takes you back |

## Check yourself

1. Why do we work on a branch?
2. What is a conflict, and who solves it?

<details><summary>Answers</summary>

1. So `main` keeps working while we try things.
2. Two people changed the same line. People solve it, not Git.

</details>

---

[Back: Lesson 2: Save your work with Git](../02-save-your-work-with-git/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 4: Let a script do it](../04-let-a-script-do-it/README.md)

Created by **Emmanuel N (Here2ServeU)**
