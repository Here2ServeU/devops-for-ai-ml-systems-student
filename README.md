# DevOps for AI/ML Systems

A free, hands-on course by **Emmanuel N (Here2ServeU)** · Transformed 2 Succeed (T2S)

You will open a small bakery on your own computer. You save it, test it, pack it, ship it and watch it. Then you give it an AI helper, and use the same steps to keep the AI honest. You start from zero.

```mermaid
flowchart LR
    save[Save it] --> check[Check it] --> pack[Pack it] --> ship[Ship it] --> watch[Watch it] --> ai[Do it all<br>for AI]
```

## Start here

1. Read [Lesson 0](lessons/00-welcome/README.md).
2. Set up your computer with [Lesson 1](lessons/01-set-up-your-computer/README.md).
3. Go one lesson at a time.

You need a Mac, Windows or Linux computer with 8 GB of memory and 20 GB of free disk space. Everything is free, and runs on your own computer.

## One picture to remember

![The wall comes down. A wall between two people comes down, and five steps make a loop](drawings/00-welcome.png)

## Lessons

| Module | # | Lesson | You will | Time |
| --- | --- | --- | --- | --- |
| 1 | 0 | [What is DevOps?](lessons/00-welcome/README.md) | see the whole picture | 6 min |
| 1 | 1 | [Set up your computer](lessons/01-set-up-your-computer/README.md) | put your tools on the shelf | 10 min |
| 2 | 2 | [Save your work with Git](lessons/02-save-your-work-with-git/README.md) | take photos of your work, and go back | 13 min |
| 2 | 3 | [Work as a team](lessons/03-work-as-a-team/README.md) | try things in a copy, and solve a conflict | 10 min |
| 2 | 4 | [Let a script do it](lessons/04-let-a-script-do-it/README.md) | catch a very strange bug | 14 min |
| 3 | 5 | [Pack it in a box](lessons/05-pack-it-in-a-box/README.md) | put the shop in a box | 14 min |
| 3 | 6 | [Run a team of boxes](lessons/06-run-a-team-of-boxes/README.md) | start two boxes that talk | 11 min |
| 4 | 7 | [A robot checks your work](lessons/07-a-robot-checks-your-work/README.md) | let GitHub check every change | 14 min |
| 4 | 8 | [Keep the keys safe](lessons/08-keep-the-keys-safe/README.md) | stop a key before it gets out | 10 min |
| 5 | 9 | [Ship it, and undo it](lessons/09-ship-it-and-undo-it/README.md) | ship a new version, and undo a bad one | 18 min |
| 5 | 10 | [Build from a plan](lessons/10-build-from-a-plan/README.md) | build from a file, and repair it | 11 min |
| 5 | 11 | [Watch the shop](lessons/11-watch-the-shop/README.md) | see your shop, and hear the bell | 13 min |
| 6 | 12 | [Bake the same model twice](lessons/12-bake-the-same-model-twice/README.md) | teach a model, and make it again | 12 min |
| 6 | 13 | [Guard the model's door](lessons/13-guard-the-models-door/README.md) | stop a bad model, and teach it new things | 18 min |

The whole course takes **2 hours and 54 minutes**. Downloads and breaks are extra.

| Module | Its name | The big question |
| --- | --- | --- |
| 1 | Get ready | What is DevOps, and what do I need? |
| 2 | Work without fear | How do I change things, and never lose anything? |
| 3 | Pack it | How does it run on every computer? |
| 4 | Let robots help | Who checks my work when I am tired? |
| 5 | Ship it, and watch it | How do I send it out, and know that it is well? |
| 6 | DevOps for AI and ML | What is different when the program learns? |

## Jump to any lesson

```bash
scripts/course.sh start 5    # builds everything you need for Lesson 5
scripts/course.sh stop       # stops the boxes, and deletes the practice cluster
```

`start` never deletes your work. It moves your old project to a new name first.

## Also in here

| Folder or file | What is inside |
| --- | --- |
| [app/](app/) | the bakery: a small web shop |
| [lessons/](lessons/) | the lessons, with their files |
| [drawings/](drawings/) | one picture for each lesson |
| [scripts/](scripts/) | the helpers |
| [GLOSSARY.md](GLOSSARY.md) | every new word, in one line |

## Where this course fits

This is **course 3 of 12**, and foundation 3 of 4.

| # | Course |
| --- | --- |
| 1 | [Linux for AI/ML Systems](https://github.com/Here2ServeU/linux-for-ai-ml-systems) |
| 2 | [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems) |
| **3** | **DevOps for AI/ML Systems: you are here** |
| 4 | [Cloud for AI/ML Systems](https://github.com/Here2ServeU/cloud-for-ai-ml-systems-student) |

You can start here, even if you did not do the first two.

## Made with

[Git](https://git-scm.com), [Python](https://www.python.org), [Docker](https://www.docker.com), [GitHub Actions](https://github.com/features/actions), [kind](https://kind.sigs.k8s.io), [Kubernetes](https://kubernetes.io), [Terraform](https://developer.hashicorp.com/terraform), [Prometheus](https://prometheus.io) and [Grafana](https://grafana.com).

Code: MIT. Course text and drawings: © Emmanuel Naweji. See [LICENSE](LICENSE).

---

Created by **Emmanuel N (Here2ServeU)** · Every T2S course: [transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)
