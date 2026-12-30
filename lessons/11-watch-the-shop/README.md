# Lesson 11: Watch the shop

**Module 5:** Ship it, and watch it · **Time:** 13 minutes · **Cost:** free · **You need:** Lesson 10

## The idea

You drive a car with no windows and no speed dial. How is it going? You find out when you hit a tree.

Shipping without watching is like that. So we build a **watch tower**:

- **Metrics:** numbers, such as "how many orders?"
- **Prometheus:** walks past the shop every 5 seconds, and writes the numbers down.
- **Grafana:** turns the numbers into pictures.
- **Alert:** a bell that rings when something is wrong, so you do not have to stare at the pictures.

![The watch tower. A tower counts the orders, a picture shows them, and a bell rings](../../drawings/11-watch-the-shop.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 11
```

**1. Start the shop and the tower.**

```bash
cd ~/bakery
cp -R ~/devops-course/lessons/11-watch-the-shop/watch .
export COMPOSE_FILE=compose.yaml:watch/watch.yaml
docker compose up -d --build --wait
docker compose ps
```

The `export` line tells Compose to read two files. Four boxes start: the shop, the book, Prometheus and Grafana.

**2. See the numbers.**

```bash
curl "localhost:8080/order?cake=1"
curl "localhost:8080/order?dragon=1"
curl localhost:8080/metrics
```

```text
bakery_orders_total 1
bakery_refused_total 1
```

The shop counts good orders and refused ones. We do not sell dragons.

**3. Let the customers in.** Open a **second** terminal:

```bash
bash ~/bakery/watch/customers.sh
```

Every second, somebody orders something. Leave it running.

**4. See the picture.** Open [localhost:3000/d/bakery](http://localhost:3000/d/bakery) in your browser. You need no password.

Watch for a minute. How many orders come in each minute? How many do we refuse?

## Break it, then fix it: close the shop

Go to [localhost:9090/alerts](http://localhost:9090/alerts). The bell `ShopIsClosed` is green. Now close the shop:

```bash
docker compose stop shop
```

Watch the page. After a moment it says **Pending**, then **Firing**. The bell rings! Grafana shows a `0`.

**Fix it:**

```bash
docker compose start shop
```

Soon the bell is quiet again.

## Safety first

Ring the bell only for things that a person must fix now. If a bell rings all day, people stop listening. And never put names, passwords or messages in your metrics.

## Clean up

Press **Ctrl + C** in the second terminal. Then, in the first one:

```bash
docker compose down
unset COMPOSE_FILE
git add .
git commit -m "Watch the shop"
```

## If something goes wrong

| You see | Do this |
| --- | --- |
| Grafana says `No data` | Wait a minute. Is `customers.sh` still running? |
| `port is already allocated` | Another program has door 3000, 8080 or 9090. Close it, or run `docker compose down` |
| Only two boxes in `docker compose ps` | You are in a new terminal. Run the `export` line again |
| The customers say `The shop is closed!` | The shop is stopped: `docker compose start shop` |

## Check yourself

1. What is a metric?
2. Why does the bell wait 15 seconds?

<details><summary>Answers</summary>

1. A name and a number, such as how many orders.
2. So that a tiny hiccup does not wake anyone.

</details>

---

[Back: Lesson 10: Build from a plan](../10-build-from-a-plan/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 12: Bake the same model twice](../12-bake-the-same-model-twice/README.md)

Created by **Emmanuel N (Here2ServeU)**
