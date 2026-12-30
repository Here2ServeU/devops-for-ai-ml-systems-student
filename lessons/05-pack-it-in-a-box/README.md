# Lesson 5: Pack it in a box

**Module 3:** Pack it · **Time:** 14 minutes · **Cost:** free · **You need:** Lesson 4, and Docker running

## The idea

You bring soup to a friend's house. They have no bowl, no spoon and no stove. "It worked at my house!"

Next time, you pack a **lunchbox** with the soup, the bowl and the spoon. Now you can eat anywhere.

- **Dockerfile:** the packing list.
- **Image:** the packed lunchbox. Closed, and ready to copy.
- **Container:** the lunchbox, open and running. One image can make many containers.

![The lunchbox. A packing list becomes a closed box, and then open boxes](../../drawings/05-pack-it-in-a-box.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 5
```

**1. Read the packing list.**

```bash
cd ~/bakery
cp ~/devops-course/lessons/05-pack-it-in-a-box/Dockerfile .
cat Dockerfile
```

`FROM` starts with a box that already has Python. `COPY` puts our files in. `USER` says who we are inside. `CMD` says what to run.

**2. Pack the box.**

```bash
docker build -t shop:1 .
```

`-t shop:1` gives it a name, `shop`, and a version, `1`. The dot means "the files are here".

**3. Open it.**

```bash
docker run -d --name shop -p 8080:8080 shop:1
sleep 2
curl localhost:8080
```

```text
Welcome to the bakery! Version 1, from 3f1c9a7be210
```

`sleep 2` waits two seconds, so the shop has time to open. `-d` runs it in the background. `-p 8080:8080` joins door 8080 on your computer to door 8080 on the box. The strange name at the end is the name of the box.

**4. Change the greeting, not the box.**

```bash
docker rm -f shop
docker run -d --name shop -p 8080:8080 -e GREETING="Happy birthday!" shop:1
sleep 2
curl localhost:8080
```

Same box, new words. `-e` hands in a **setting** from outside.

**5. Look inside.**

```bash
docker ps
docker logs shop
docker exec shop ls
```

`ps` shows what runs. `logs` shows what the box said. `exec` runs a command inside it.

## Break it, then fix it: forget the spoon

Open the `Dockerfile`, and take `menu.py` out of the `COPY` line:

```dockerfile
COPY VERSION shop.py ./
```

```bash
docker rm -f shop
docker build -t shop:broken .
docker run -d --name shop shop:broken
sleep 2
docker ps
```

It built, but the box is not in the list. Where is the clue?

```bash
docker logs shop
```

```text
ModuleNotFoundError: No module named 'menu'
```

We forgot to pack the menu. **Fix it:** put `menu.py` back in the `COPY` line, and clean up:

```bash
docker rm -f shop
docker build -t shop:1 .
git add Dockerfile
git commit -m "Pack the shop in a box"
```

## Safety first

`USER 65534` means "an ordinary user", not **root**, the user who may do anything. If a bad person breaks in, they get much less power.

## If something goes wrong

| You see | Do this |
| --- | --- |
| `Cannot connect to the Docker daemon` | Open Docker Desktop, and wait a minute |
| `port is already allocated` | Close the shop from Lesson 4 with **Ctrl + C**, or run `docker rm -f shop` |
| `The container name "/shop" is already in use` | `docker rm -f shop`, then run it again |
| `Connection reset by peer` | The shop is still opening. Wait two seconds |
| `requires 1 argument` from `docker build` | You forgot the dot at the end |

## Check yourself

1. What is the difference between an image and a container?
2. A box starts and stops at once. What do you type first?

<details><summary>Answers</summary>

1. An image is packed and closed. A container is open and running.
2. `docker logs`, and the name of the box.

</details>

---

[Back: Lesson 4: Let a script do it](../04-let-a-script-do-it/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 6: Run a team of boxes](../06-run-a-team-of-boxes/README.md)

Created by **Emmanuel N (Here2ServeU)**
