# Lesson 1: Set up your computer

**Module 1:** Get ready · **Time:** 10 minutes · **Cost:** free · **You need:** a Mac, Windows or Linux computer with 8 GB of memory and 20 GB of free space

## The idea

A baker gets the bowls out before baking. We put our tools on the shelf now, so we never have to stop later. Downloads take extra time.

| Tool | Its one job | From |
| --- | --- | --- |
| **Git** | remembers every version | Lesson 2 |
| **Python** | runs our shop | Lesson 2 |
| **Docker** | packs things in boxes | Lesson 5 |
| **gh** | talks to GitHub | Lesson 7 |
| **kind** and **kubectl** | build a practice cluster, and talk to it | Lesson 9 |
| **Terraform** | builds things from a plan | Lesson 10 |

![The kitchen shelf. Eight tools on a kitchen shelf](../../drawings/01-set-up-your-computer.png)

## Meet the terminal

The **terminal** is a window where you type commands instead of clicking.

- **Mac:** press `Cmd` + `Space`, type `Terminal`, and press `Enter`.
- **Linux:** open the app called Terminal.
- **Windows:** first get Linux. Right-click **PowerShell** in the Start menu, choose **Run as administrator**, and type `wsl --install`. Restart, and open **Ubuntu**. From now on, "terminal" means this Ubuntu window.

Type this, and press `Enter`:

```bash
echo hello
```

It prints `hello`. You just ran a command.

## Do it

**1. Get Docker.** Download [Docker Desktop](https://www.docker.com/products/docker-desktop/), install it and open it. Wait until it says it is running. On Windows, also open its settings, then **Resources**, then **WSL integration**, and switch on **Ubuntu**.

**2. Get Homebrew.** Homebrew installs the other tools for you. It works on a Mac and in Ubuntu. In Ubuntu, run this first:

```bash
sudo apt update && sudo apt install -y build-essential curl git
```

Then open [brew.sh](https://brew.sh), copy the install command, and run it. At the end it prints **Next steps**. Run those lines too.

**3. Get the other tools.**

```bash
brew install git python gh kind kubectl
brew tap hashicorp/tap && brew install hashicorp/tap/terraform
```

**4. Tell Git who you are.** Git writes your name beside each change.

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

**5. Get the course.**

```bash
git clone https://github.com/Here2ServeU/devops-for-ai-ml-systems-student ~/devops-course
cd ~/devops-course
```

`cd` means "change directory": go into that folder.

**6. Check the shelf.**

```bash
scripts/check-tools.sh
```

You want `PASS` on every line, and then `Your computer is ready.` A line with `FAIL` tells you what to fix.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `command not found: brew` | Run the **Next steps** lines from Homebrew, and open a new terminal |
| `Docker is not running` | Open Docker Desktop, and wait a minute |
| `docker is missing` in Ubuntu on Windows | Switch on Ubuntu in Docker Desktop: **Resources**, then **WSL integration** |
| `Permission denied` for a script | Type `bash` in front: `bash scripts/check-tools.sh` |

## Check yourself

1. What is a terminal?
2. Which tool packs things in boxes?

<details><summary>Answers</summary>

1. A window where you type commands.
2. Docker.

</details>

---

[Back: Lesson 0: What is DevOps?](../00-welcome/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 2: Save your work with Git](../02-save-your-work-with-git/README.md)

Created by **Emmanuel N (Here2ServeU)**
