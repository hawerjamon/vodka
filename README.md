<p align="center">
  <a href="https://hawerjamon.github.io/nasdaq-composite/">
    <img src="docs/assets/banner.svg" alt="Nasdaq Composite" width="840">
  </a>
</p>

<a href="https://hawerjamon.github.io/nasdaq-composite/">⬆️ Open the Nasdaq Composite website</a>

<h1 align="center">Nasdaq Composite</h1>

<p align="center"><em>Nasdaq Composite index toolkit: level, breadth, top contributors and momentum from one bundled CSV.</em></p>

---

## What it does

- IXIC level + 1d/30d change
- Breadth (advancers/decliners)
- Top contributors to index move

## Quick start

```bash
git clone https://github.com/hawerjamon/nasdaq-composite
cd nasdaq-composite
pip install -r requirements.txt
python -m nasdaq_composite scan
```

## Sample output

```text
IXIC 19,872.44 +0.88% | adv 61% | top: NVDA +0.31, AAPL +0.18, MSFT +0.12
```

## Markets & indices

Tracks the Nasdaq Composite (IXIC); compare with the S&P 500, Dow Jones Industrial Average, Nasdaq-100 and global gauges like the Hang Seng Index.

## FAQ

**What is the Nasdaq Composite?** — A market-cap weighted index of Nasdaq-listed stocks. This CLI reports its level, breadth and contributors.
**How are contributors computed?** — Contribution = component weight × daily move, from the bundled snapshot.
**Is this investment advice?** — No. Educational use only.

## Citation

```bibtex
@software{nasdaq_composite,
  title = {Nasdaq Composite},
  author = {hawerjamon},
  year = {2026},
  url = {https://github.com/hawerjamon/nasdaq-composite}
}
```

Code: https://github.com/hawerjamon/nasdaq-composite

## Disclaimer

Educational and informational use only. Not investment advice.
