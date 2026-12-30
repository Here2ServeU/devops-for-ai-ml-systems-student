# Lesson 9: Ship it, and undo it

**Module 5:** Ship it, and watch it · **Time:** 18 minutes · **Cost:** free · **You need:** Lesson 8

## The idea

It is 3 in the morning. A box stops. Who starts it again? You are asleep.

**Kubernetes** is a manager who never sleeps. You say what you **want**: "three shops, please." The manager counts, all day and all night. If one is missing, a new one starts.

It also helps you ship. It swaps the old boxes for new ones, one at a time, so the shop never closes. And if the new ones are bad, it goes back.

- **Cluster:** computers that work as one.
- **Pod:** a wrapper around your box. The smallest thing Kubernetes runs.
- **Deployment:** the manager who keeps the right number of pods.
- **Service:** one steady address for all of them.
- **CD:** continuous delivery. Every good change can go out, quickly and safely.

![The manager who counts. A manager wants three, and brings a bad version back](../../drawings/09-ship-it-and-undo-it.png)

## Do it

Going straight on? Keep working in `~/bakery`. Skipped a lesson? This gets everything ready:

```bash
cd ~/devops-course && scripts/course.sh start 9
```

**1. Build a small cluster.**

```bash
cd ~/bakery
cp ~/devops-course/lessons/09-ship-it-and-undo-it/{kind.yaml,shop.yaml,ship.sh} .
kind create cluster --config kind.yaml
kubectl get nodes
```

It takes about a minute. The cluster is one pretend computer inside Docker.

**2. Send in the box, and make a wish.**

```bash
docker build -t shop:1 .
kind load docker-image shop:1 --name bakery
cat shop.yaml
kubectl apply -f shop.yaml
kubectl get pods
```

`shop.yaml` is a list of wishes. Look for `replicas: 3`.

**3. Visit the shops.**

```bash
curl localhost:8090
curl localhost:8090
curl localhost:8090
```

Look at the names at the end. Different pods answer you. The **service** shares the visitors.

**4. Lose one.** Copy the name of one of your pods from the list:

```bash
kubectl get pods
kubectl delete pod PUT-A-POD-NAME-HERE
kubectl get pods
```

Still three! One is only a few seconds old. This is called **self-healing**.

**5. Ship version 2.** Write a new version number, and save it. Then ship:

```bash
echo 2 > VERSION
git add .
git commit -m "Ship version 2"
cat ship.sh
bash ship.sh
curl localhost:8090
```

`ship.sh` checks, packs, sends, and waits. You want `SHIPPED version 2`.

## Break it, then fix it: ship a bad one

Remember the forgotten spoon from Lesson 5? In the `Dockerfile`, take `menu.py` out of the `COPY` line again. Then ship it as version 3:

```bash
echo 3 > VERSION
bash ship.sh
```

The tests are green, because the code is fine. The **box** is not. Wait a minute while the manager tries. In a second terminal, visit the shop:

```bash
curl localhost:8090
```

Still open! Version 2 serves everyone while version 3 falls over. Then the script gives up:

```text
Version 3 did not start. WENT BACK to the old one.
```

No customer noticed. **Fix it:** bring back your last good files.

```bash
git restore Dockerfile VERSION
kubectl get pods
```

## Safety first

Going back is not a failure. It is the plan. Before you ship anything, ask: "How do I undo this?" If nobody knows, do not ship yet.

## Clean up

```bash
kind delete cluster --name bakery
```

## If something goes wrong

| You see | Do this |
| --- | --- |
| `ErrImageNeverPull` or `ImagePullBackOff` | You forgot `kind load`. Run that line again |
| `node(s) already exist` | An old cluster is there: `kind delete cluster --name bakery` |
| `connection refused` at 8090 | Wait until the pods say `1/1` |
| `The connection to the server ... was refused` | Open Docker Desktop, and wait a minute |
| `ship.sh` stops at step 1 | A test is red. Read which one, and fix it first |

## Check yourself

1. You ask for 3 pods, and delete 1. What happens?
2. Why did the shop stay open when version 3 was bad?

<details><summary>Answers</summary>

1. The deployment makes a new one, so there are 3 again.
2. The old pods stay until the new ones are ready. They never were, so we went back.

</details>

---

[Back: Lesson 8: Keep the keys safe](../08-keep-the-keys-safe/README.md) · [All lessons](../../README.md#lessons) · [Next: Lesson 10: Build from a plan](../10-build-from-a-plan/README.md)

Created by **Emmanuel N (Here2ServeU)**
