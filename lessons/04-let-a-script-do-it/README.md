# Lesson 4: Let a script do it

**Module 2:** Work without fear · **Time:** 14 minutes · **Cost:** free · **You need:** Lesson 3

## The idea

Every morning, the baker does the same ten things. One day she is tired, and forgets to check the oven.

A robot never gets tired. Give it a list, and it does the same steps, in the same order, every time.

- **Script:** a list of commands in a file.
- **Test:** a small promise about your code, that a robot can check.
- **Automation:** letting scripts do the boring work.

![The checklist robot. A robot with a checklist finds a red promise](../../drawings/04-let-a-script-do-it.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 4
```

**1. Run your first script.**

```bash
cd ~/bakery
cp ~/devops-course/lessons/04-let-a-script-do-it/{hello.sh,test_menu.py,check.sh} .
cat hello.sh
bash hello.sh
```

**2. Read a promise.**

```bash
cat test_menu.py
```

Look at the first test. It says: one cake must cost 20. If someone changes the price by mistake, the robot will tell us.

**3. Try something silly.** Open the shop with `python3 shop.py`. From a second terminal, buy **minus one** cake:

```bash
curl "localhost:8080/order?cake=-1"
```

```text
Order 1: $-20. Thank you!
```

The shop pays **you** 20 dollars! Close the shop with **Ctrl + C**.

**4. Let the robot find it.**

```bash
cat check.sh
bash check.sh
```

```text
FAIL: test_no_negative_cakes
```

Red. That is good news: the robot found the bug before a customer did.

**5. Fix it.** Open `menu.py`. In `total`, just **above** the line that starts with `money = money`, add two lines. Line them up with it:

```python
        if how_many < 1:
            raise ValueError("order at least one")
```

```bash
bash check.sh
```

You want `ALL GOOD`. Save it:

```bash
git add .
git commit -m "Add checks, and refuse negative orders"
```

## Safety first

Look for `set -euo pipefail` near the top of a script. It means "stop at the first mistake". Without it, a script can fail in the middle and carry on, like a baker who drops the eggs and keeps mixing.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `IndentationError` | The spaces are wrong. `if` lines up with `money = money`. `raise` has 4 more spaces |
| `No such file or directory` | You are in the wrong folder: `cd ~/bakery` |
| The test is still red after your fix | Did you save the file? Is the `if` inside the `for`? |
| `Address already in use` | The shop still runs in another terminal. Press **Ctrl + C** there |

## Check yourself

1. What is a script?
2. Why is a red test good news?
3. Think of one boring job you do each day. What would your script say?

<details><summary>Answers</summary>

1. A list of commands in a file.
2. The robot found the problem before a customer did.

</details>

---

[Back: Lesson 3: Work as a team](../03-work-as-a-team/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 5: Pack it in a box](../05-pack-it-in-a-box/README.md)

Created by **Emmanuel N (Here2ServeU)**
