# Lesson 10: Build from a plan

**Module 5:** Ship it, and watch it · **Time:** 11 minutes · **Cost:** free · **You need:** Lesson 9

## The idea

You build a shop by hand. Then someone wants ten more, exactly the same. Can you remember every nail?

A builder uses a **drawing**. Anyone can build from it, and every shop is the same.

**Infrastructure as code** means that we write down the computers, networks and settings we want in a file. **Terraform** reads the file and builds it. Want a change? Change the file, not the wall.

We practice with something small and free: one sign for each town. In a cloud, the same four commands build real computers.

![The drawing on the wall. A drawing becomes three shops, and one that is lost comes back](../../drawings/10-build-from-a-plan.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 10
```

**1. Read the plan.**

```bash
cd ~/bakery
mkdir infra
cp ~/devops-course/lessons/10-build-from-a-plan/main.tf infra/
cd infra
cat main.tf
```

`variable` is a setting: our two towns. `resource` is a thing we want: one sign for each town.

**2. Look before you build.**

```bash
terraform init
terraform plan
```

`init` fetches the helpers. `plan` changes **nothing**. It says what it would do: `Plan: 2 to add, 0 to change, 0 to destroy.`

**3. Build it.**

```bash
terraform apply
```

Read the plan again, and type `yes`. Then look:

```bash
cat towns/river.txt
```

**4. Open one more shop.** In `main.tf`, add the beach:

```text
  default = ["river", "hill", "beach"]
```

```bash
terraform plan
terraform apply
```

`1 to add`. The other two are fine, so it leaves them alone.

## Break it, then fix it: the wind takes a sign

```bash
rm towns/hill.txt
terraform plan
```

Terraform notices: `1 to add`. The real world does not match the drawing. This is called **drift**. **Fix it:**

```bash
terraform apply
cat towns/hill.txt
```

## Keep going

**5. Save the plan, and take it all away.**

```bash
terraform destroy
cd ~/bakery
printf '%s\n' "infra/.terraform/" "infra/*.tfstate*" "infra/towns/" >> .gitignore
git add .
git commit -m "Build the signs from a plan"
```

Type `yes`. In a cloud, `destroy` also stops the bill. The plan is in Git, so you can build it all again in a minute.

## Safety first

Read the last line of the plan every time. If it says `destroy`, and you did not expect that, stop. Also keep the **state** out of Git, because it can hold secrets.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `Inconsistent dependency lock file` or `run "terraform init"` | Run `terraform init` in the `infra` folder |
| `No configuration files` | You are in the wrong folder: `cd ~/bakery/infra` |
| `Apply cancelled` | You typed `y`. It wants the whole word `yes` |
| `Missing item separator` | A comma is missing between two towns |

## Check yourself

1. Which command looks, and changes nothing?
2. What is drift?

<details><summary>Answers</summary>

1. `terraform plan`.
2. The real world does not match the file any more.

</details>

---

[Back: Lesson 9: Ship it, and undo it](../09-ship-it-and-undo-it/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 11: Watch the shop](../11-watch-the-shop/README.md)

Created by **Emmanuel N (Here2ServeU)**
