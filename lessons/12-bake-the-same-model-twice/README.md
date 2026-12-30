# Lesson 12: Bake the same model twice

**Module 6:** DevOps for AI and ML · **Time:** 12 minutes · **Cost:** free · **You need:** Lesson 11

## The idea

The bakery gets many messages. "My cake is late, and the party is today!" is **urgent**. "Thanks for the yummy cookie" can wait. We want an **AI helper** that sorts them.

A normal program follows rules that a person wrote. An **AI model** learns from examples. We give it homework: 800 messages, each with the right answer. It finds the pattern by itself. This is called **training**, and it is a kind of **machine learning (ML)**.

But there is a new problem. Grandma's cake tastes different every time, because she never measures the sugar. A model is like that too. **Four things** decide what comes out:

| What | In the kitchen | How we keep it |
| --- | --- | --- |
| **Code** | the steps | Git |
| **Data** | the ingredients | Git, and a fingerprint |
| **Settings** | the oven dial | a file in Git |
| **Python version** | the oven | the box from Lesson 5 |

DevOps for normal programs watches the code. **DevOps for AI, called MLOps, watches all four.**

![Grandma's recipe. Four things go into the oven, and a cake comes out with a receipt](../../drawings/12-bake-the-same-model-twice.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 12
```

**1. Get the helper, and look at its homework.**

```bash
cd ~/bakery
cp -R ~/devops-course/lessons/12-bake-the-same-model-twice/helper .
printf '%s\n' "helper/model.json" "helper/receipt.json" >> .gitignore
cd helper
head -5 data/learn.csv
```

Each line has a message and the right answer. We keep the **recipe** in Git, not the cake, so the model file goes in `.gitignore`.

**2. Bake it twice.**

```bash
python3 train.py
python3 train.py
```

Look at the two **fingerprints**. They are different! Same code, same homework, but a different model.

**3. Measure the sugar.**

```bash
cat settings.json
```

There it is: `"seed": null`. Training uses luck, and nobody said where the luck starts. A **seed** is the starting point. Open `settings.json`, and change `null` to `42`. Then:

```bash
git add .
git commit -m "Add the AI helper, with a seed"
python3 train.py
python3 train.py
```

The same fingerprint, twice. Now anyone can bake this model again.

**4. Give it an exam.**

```bash
python3 judge.py
```

```text
PASS  exam.csv: score 96.5, the bar is 85
```

The exam has 200 messages that the model has **never seen**. If we asked about its homework, it could just remember the answers.

**5. Read the receipt.**

```bash
cat receipt.json
```

Code, data, settings, Python, and the model's fingerprint. If somebody asks "where does this model come from?", you can answer in ten seconds.

## Break it, then fix it: a secret change

A teammate changes something, and tells nobody:

```bash
bash ~/devops-course/lessons/12-bake-the-same-model-twice/teammate.sh
python3 train.py
python3 judge.py
cat receipt.json
```

```text
FAIL  exam.csv: score 83.5, the bar is 85
```

The score fell. The code did not change. So what did? Make a guess before you look.

<details><summary>Answer</summary>

**Clue:** the `data` line on the receipt has a new fingerprint. `git status` names the file: `data/learn.csv`.

**Cause:** someone turned the answers around for messages about late cakes and parties. The model learned the wrong thing, and it did so without any error.

</details>

**Fix it:** bring the homework back, and bake again.

```bash
git restore data/learn.csv
python3 train.py
python3 judge.py
```

You get the first fingerprint back. That is what a good recipe gives you.

## Safety first

Models learn from what people write. Do not put private messages in the homework, unless the people said yes. And let a person check the answers that matter.

## If something goes wrong

| You see | Do this |
| --- | --- |
| Two different fingerprints, with a seed | Did you save `settings.json`? Look at `git diff` |
| The code on the receipt ends in `-dirty` | Commit your changes, then train again |
| `No such file or directory: 'train.py'` | `cd ~/bakery/helper` |
| `JSONDecodeError` | A comma or a quote is missing in `settings.json` |

## Check yourself

1. Which four things decide a model?
2. Why do we give the exam with new messages?
3. What did the receipt tell us?

<details><summary>Answers</summary>

1. The code, the data, the settings and the Python version.
2. It could remember its homework. New messages show what it really learned.
3. The data changed, and the code did not.

</details>

---

[Back: Lesson 11: Watch the shop](../11-watch-the-shop/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 13: Guard the model's door](../13-guard-the-models-door/README.md)

Created by **Emmanuel N (Here2ServeU)**
