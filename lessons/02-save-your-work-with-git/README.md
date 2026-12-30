# Lesson 2: Save your work with Git

**Module 2:** Work without fear · **Time:** 13 minutes · **Cost:** free · **You need:** Lesson 1

## The idea

You make a cake in steps, and take a photo after each one. On step 5 the cake falls over. No problem: look at photo 4, and build it again.

**Git** is that photo album, for files. Each photo is called a **commit**. It holds all your files, the date, your name, and a short note that says why.

- **Commit:** a saved moment you can go back to.
- **Repository (repo):** a folder that Git looks after.
- **Diff:** what changed since the last photo.

![The photo album. Four photos of a cake, and one step back](../../drawings/02-save-your-work-with-git.png)

## Do it

**1. Open the bakery.**

```bash
cd ~/devops-course && scripts/course.sh start 2
cd ~/bakery
ls
cat menu.py
```

You have a small shop. `menu.py` holds the prices. `shop.py` answers visitors.

**2. Visit your shop.**

```bash
python3 shop.py
```

It keeps running, so this terminal is busy. Open a **second** terminal and place an order:

```bash
curl "localhost:8080/order?cake=1&cookie=3"
```

```text
Order 1: $26. Thank you!
```

Now press **Ctrl + C** in the first terminal to close the shop.

**3. Take the first photo.**

```bash
git init -b main
git add .
git commit -m "The bakery opens"
```

`git add` chooses what goes in the photo. The dot means everything here. `git commit` takes the photo.

**4. Change something, and look.** Open `menu.py` in your editor. Under the cake, add a pie. Mind the spaces and the comma:

```python
    "pie": 12,
```

Save the file. What does Git see?

```bash
git diff
```

A line with `+` is new. A line with `-` is gone. Take another photo:

```bash
git commit -am "Add pie to the menu"
git log --oneline
```

**5. Undo a mess you did not save.** Oh no. A cat walks over the keyboard:

```bash
echo "meow" > menu.py
cat menu.py
git restore menu.py
cat menu.py
```

The whole menu was gone. Now it is back.

**6. Undo a mistake you did save.** Open `menu.py` and change the cake from `20` to `2`. Oops, that is almost free. And you save it:

```bash
git commit -am "Cheap cakes"
git revert --no-edit HEAD
git log --oneline
```

`revert` does not tear the photo out. It takes a **new** photo that undoes the old one. So the album always tells the truth.

## Safety first

`git restore` throws away changes that you did not save, and they do not come back. Read `git diff` first.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `Address already in use` | Your shop still runs in another terminal. Press **Ctrl + C** there |
| `Please tell me who you are` | Do step 4 of Lesson 1 |
| `SyntaxError` when you open the shop | Look for a missing comma or quote in `menu.py`, or run `git restore menu.py` |
| `not a git repository` | You are in the wrong folder: `cd ~/bakery` |
| Git opens a strange screen | Press `q` for a list. For a note, type `:q` and press **Enter** |

## Check yourself

1. What is a commit?
2. What is the difference between `git restore` and `git revert`?
3. Tell a friend why Git is like a photo album.

<details><summary>Answers</summary>

1. A saved moment of all your files, with a note.
2. `restore` throws away changes you did not save. `revert` undoes a saved change with a new commit.

</details>

---

[Back: Lesson 1: Set up your computer](../01-set-up-your-computer/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 3: Work as a team](../03-work-as-a-team/README.md)

Created by **Emmanuel N (Here2ServeU)**
