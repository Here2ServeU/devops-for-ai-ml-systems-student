# Lesson 13: Guard the model's door

**Module 6:** DevOps for AI and ML · **Time:** 18 minutes · **Cost:** free · **You need:** Lesson 12

## The idea

A cook changes one small thing. The cake looks the same. A **judge** at the door takes one bite, and sends it back. No guest ever knew.

Our tests check if the **code** works. They cannot taste. So a model needs one more step at the door: a **quality gate**. Below the bar? It does not ship.

And there is one more surprise. A normal program does the same thing next year. A model gets **worse by itself**, because the world changes and the model does not. This is called **drift**.

![The judge. A judge stops a bad cake, and an old cake learns new words](../../drawings/13-guard-the-models-door.png)

## What you know, and what is new

| You did this for the shop | The AI helper needs it too | And also |
| --- | --- | --- |
| Save the code (Lesson 2) | yes | save the data and the settings |
| Test it (Lesson 4) | yes | test the data, and **judge** the model |
| Pack it (Lesson 5) | yes | put the receipt in the box |
| Robot at the gate (Lesson 7) | yes | the robot trains and judges |
| Go back (Lesson 9) | yes | go back to the old recipe, and bake again |
| Watch it (Lesson 11) | yes | watch if the answers are still **right** |

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 13
```

**1. Get the pipeline.**

```bash
cd ~/bakery
cp -R ~/devops-course/lessons/13-guard-the-models-door/helper .
mv helper/helper.yml .github/workflows/
cat helper/pipeline.sh
git add .
git commit -m "Guard the helper's door"
```

Four steps: **test, train, judge, pack**. One red step stops everything below it.

**2. Run it. Green!**

```bash
bash helper/pipeline.sh
```

You want `PASS`, and then `GREEN: this model can ship.`

**3. Ask your helper.**

```bash
docker run -d --name helper -p 8081:8080 helper
sleep 2
curl "localhost:8081/ask?text=my+cake+is+late+and+the+party+is+today"
curl "localhost:8081/ask?text=thanks+for+the+yummy+cookie"
curl localhost:8081/health
```

The first message is `urgent`. The second is `normal`. `/health` also shows the receipt, so you always know **which** model is answering.

## Break it, then fix it: the harmless change

A teammate wants training to be faster:

```bash
docker rm -f helper
bash ~/devops-course/lessons/13-guard-the-models-door/faster.sh
bash helper/pipeline.sh
```

```text
FAIL  exam.csv: score 52.5, the bar is 85
```

The tests are green. The code runs. But the model is now about as good as a coin. The judge stops it, and step 4 never runs. **Fix it:**

```bash
git show HEAD
git revert --no-edit HEAD
bash helper/pipeline.sh
```

`GREEN` again.

## Keep going

**4. The world changes.** Months go by. The bakery now has an app and drivers. People write new words: "the driver is lost", "the app is stuck". Give your model an exam from **today**:

```bash
python3 helper/judge.py helper/data/new-exam.csv
```

```text
FAIL  new-exam.csv: score 48.0, the bar is 85
```

Nobody touched the model. Nobody touched the code. It just never learned these words. That is **drift**.

**5. Teach it again.** Add 400 newer messages to the homework, and bake:

```bash
tail -n +2 helper/data/new-learn.csv >> helper/data/learn.csv
python3 helper/train.py
python3 helper/judge.py
python3 helper/judge.py helper/data/new-exam.csv
```

```text
PASS  exam.csv: score 96.5, the bar is 85
PASS  new-exam.csv: score 93.0, the bar is 85
```

It learned the new words, and it did not forget the old ones. Save the new recipe:

```bash
git add .
git commit -m "Teach the helper about the app and the drivers"
bash helper/pipeline.sh
```

Did you do Lesson 7? Then `git push`, and the robot trains and judges your model too.

## Safety first

Do not "fix" a red judge by lowering the bar. That is like firing the judge because the cake was bad. Choose the bar **before** you see the score.

## Clean up

```bash
docker rm -f helper
cd ~/devops-course && scripts/course.sh stop
```

No cluster there? That is fine. Your project stays in `~/bakery`.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `choose a seed in settings.json` | The seed is `null` again. Set it to `42` |
| `Cannot connect to the Docker daemon` in step 4 | Open Docker Desktop, and run the pipeline again |
| `port is already allocated` | `docker rm -f helper` |
| The new exam still fails after training | Run `git diff --stat`. Did `learn.csv` grow by 400 lines? |

## Check yourself

1. The tests were green. Why did the judge say no?
2. What is drift, and how do you fix it?
3. Why do we check **both** exams at the end?

<details><summary>Answers</summary>

1. The tests check if the code works. The judge checks if the answers are good.
2. The world changed, and the model did not. Teach it with newer examples.
3. The model could learn new things and forget old ones.

</details>

## Your turn

Can you do these without help?

- [ ] Add `"juice": 3` to the menu, with a test, on a branch.
- [ ] Ship it as a new version, and then go back to the old one.
- [ ] Add a new alarm that rings when we refuse too many orders.
- [ ] Give the helper ten messages of your own, and bake again.
- [ ] Raise the bar to 90. Does your model still pass?

**Hints:** Lessons 3, 9, 11, 12 and 13, in that order.

## What next?

- Take the next course, [Cloud for AI/ML Systems](https://github.com/Here2ServeU/cloud-for-ai-ml-systems-student).
- Teach one lesson to a friend. It is the best way to find out what you know.

Well done. You built it, you shipped it, you broke it, and you fixed it.

---

[Back: Lesson 12: Bake the same model twice](../12-bake-the-same-model-twice/README.md) · [All lessons](../../README.md#lessons)

Created by **Emmanuel N (Here2ServeU)**
