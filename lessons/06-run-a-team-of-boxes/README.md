# Lesson 6: Run a team of boxes

**Module 3:** Pack it · **Time:** 11 minutes · **Cost:** free · **You need:** Lesson 5

## The idea

Our shop counts orders in its head. Close the shop, and the count starts at 1 again.

A real bakery has an **order book**. So we hire a second helper, who only writes in the book. Now we have two boxes, and they must start together and talk.

**Docker Compose** is like the person who counts in a band: "one, two, three!" One file lists the players. One command starts them all.

- **Service:** one player, in its own box.
- **Network:** how the boxes talk. Each box has a name, like a contact in your phone.
- **Volume:** a shelf outside the boxes. Things on it stay when a box is thrown away.

![The baker and the book. Two boxes talk by name, and the order book stays](../../drawings/06-run-a-team-of-boxes.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 6
```

**1. Meet the team.**

```bash
cd ~/bakery
docker rm -f shop
cp -R ~/devops-course/lessons/06-run-a-team-of-boxes/book ~/devops-course/lessons/06-run-a-team-of-boxes/compose.yaml .
cat compose.yaml
```

Two services: `shop` and `book`. Look at `BOOK_URL: http://book:8080`. The shop finds the book **by its name**. The book opens no door to the outside, so strangers cannot reach it.

**2. Count them in.**

```bash
docker compose up -d --build --wait
docker compose ps
```

**3. Order twice.**

```bash
curl "localhost:8080/order?cake=1"
curl "localhost:8080/order?cookie=2"
```

You see `Order 1`, then `Order 2`.

**4. Throw the boxes away.**

```bash
docker compose down
docker compose up -d --wait
curl "localhost:8080/order?bread=1"
```

```text
Order 3: $4. Thank you!
```

The boxes are new, but the book is the same. That is the volume.

## Break it, then fix it: call yourself

Open `compose.yaml` and change `http://book:8080` to `http://localhost:8080`. Then:

```bash
docker compose up -d --wait
curl "localhost:8080/order?cake=1"
```

```text
I cannot reach the order book at http://localhost:8080
```

Inside a box, `localhost` means **this same box**. The shop called its own number! **Fix it:** change it back to `book`, and save:

```bash
docker compose up -d --wait
curl "localhost:8080/order?cake=1"
git add .
git commit -m "Add the order book"
```

## Safety first

`docker compose down -v` also deletes the volume. That burns the order book, and it does not come back.

## Clean up

```bash
docker compose down
```

## If something goes wrong

| You see | Do this |
| --- | --- |
| `port is already allocated` | The box from Lesson 5 still runs: `docker rm -f shop` |
| `yaml:` and a line number | The spaces are wrong. Use two spaces for each step in, and never a tab |
| `is unhealthy` | Ask the box why: `docker compose logs book` |
| `no configuration file provided` | You are in the wrong folder: `cd ~/bakery` |

## Check yourself

1. How does one box find another?
2. Why was the third order number 3, and not 1?

<details><summary>Answers</summary>

1. By its name.
2. The book is on a volume, and a volume stays when the boxes are gone.

</details>

---

[Back: Lesson 5: Pack it in a box](../05-pack-it-in-a-box/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 7: A robot checks your work](../07-a-robot-checks-your-work/README.md)

Created by **Emmanuel N (Here2ServeU)**
