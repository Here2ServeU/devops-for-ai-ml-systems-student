# Lesson 8: Keep the keys safe

**Module 4:** Let robots help · **Time:** 10 minutes · **Cost:** free · **You need:** Lesson 7

## The idea

Where do you hide the shop key? Under the doormat? Every thief looks there first.

Programs have keys too: passwords and secret codes. The "doormat" is your code. If a key gets into Git, everyone who has the repo can find it, **even after you delete it**. Remember, Git keeps every photo.

Three rules:

1. **Keep keys out of the code.**
2. **Put a guard at the door,** because people forget.
3. **Give little power.** A baker does not need the key to the bank.

![The key and the doormat. A robot stops a key on its way to Git](../../drawings/08-keep-the-keys-safe.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 8
```

**1. Make a pretend key.**

```bash
cd ~/bakery
echo "OVEN_KEY=pretend-key-12345" > .env
cat .env
```

A file called `.env` is a normal place for settings on your own computer. This key is not real.

**2. Put a guard at Git's door.**

```bash
cp ~/devops-course/lessons/08-keep-the-keys-safe/guard.sh .
cat guard.sh
cp guard.sh .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

Git runs the file `pre-commit` before every commit. If the guard says no, there is no photo.

**3. Try to sneak the key in.**

```bash
git add .
git commit -m "Add everything"
```

```text
.env:1:OVEN_KEY=pretend-key-12345
STOP: that looks like a real key. Take it out of Git.
```

Refused! And it shows you where the key is.

**4. Tell Git to look away.**

```bash
git restore --staged .env
echo ".env" >> .gitignore
git add .
git commit -m "Guard against keys in Git"
git status
```

Files in `.gitignore` are invisible to Git. The key is still on your computer, and only there.

**5. Hand over the key at the door.**

```bash
docker build -t shop:1 .
docker run -d --name shop -p 8080:8080 --env-file .env shop:1
docker exec shop printenv OVEN_KEY
docker run --rm shop:1 printenv OVEN_KEY
```

The first box prints the key, because we handed it over. The last line prints **nothing**: the packed box does not have the key inside.

**6. Check how much power the box has.**

```bash
docker exec shop id
docker exec shop touch /app/menu.py
docker rm -f shop
```

You are `nobody`, and you may not touch the menu: `Permission denied`. That is what we want.

**7. Give the robot the same guard.** Your guard only stands on your own computer. Let the robot check too. In `check.sh`, just above the last line, add:

```bash
echo "== Is a key hiding in here?"
bash guard.sh
```

```bash
bash check.sh
git commit -am "Let the robot look for keys too"
```

Did you do Lesson 7? Then `git push`, and the robot checks for keys from now on.

## Safety first

Did a real key get out? Deleting the file is not enough. **Change the lock:** cancel the old key, and make a new one. Do that first, before anything else.

## If something goes wrong

| You see | Do this |
| --- | --- |
| The guard did not stop you | Check the name: `ls .git/hooks/pre-commit`. Then run the `chmod` line again |
| `.env` still shows in `git status` | Look in `.gitignore`. The name must be on a line of its own |
| `The container name "/shop" is already in use` | `docker rm -f shop` |
| `port is already allocated` | `docker compose down`, then try again |

## Check yourself

1. Why is it not enough to delete a key from your code?
2. What do you do first when a real key gets out?
3. What does "least privilege" mean?

<details><summary>Answers</summary>

1. Git keeps every old version, so the key is still there.
2. Cancel it, and make a new one.
3. Give only the power that is needed, and no more.

</details>

---

[Back: Lesson 7: A robot checks your work](../07-a-robot-checks-your-work/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 9: Ship it, and undo it](../09-ship-it-and-undo-it/README.md)

Created by **Emmanuel N (Here2ServeU)**
