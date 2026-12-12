import argparse
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

COLORS = ["#E69F00", "#0072B2"]
MARKERS = ["o", "s"]


def load(path):
    rows = []
    inside = False
    with open(path) as f:
        for line in f:
            s = line.strip()
            if s.startswith("data"):
                inside = True
                continue
            if s.startswith("];"):
                break
            if inside and s and not s.startswith("%"):
                rows.append([float(x) for x in s.split()])
    rows.sort(key=lambda r: r[0])
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("files", nargs="+")
    parser.add_argument("--labels", nargs="+")
    parser.add_argument("--logy", action="store_true")
    parser.add_argument("-o", "--output", default="sum.png")
    args = parser.parse_args()

    labels = args.labels or [
        os.path.splitext(os.path.basename(p))[0] for p in args.files
    ]
    if len(labels) != len(args.files):
        parser.error("number of labels must match number of files")

    fig, ax = plt.subplots(figsize=(8, 5))

    for idx, (path, label) in enumerate(zip(args.files, labels)):
        rows = load(path)
        ax.plot(
            [r[0] for r in rows],
            [r[2] for r in rows],
            color=COLORS[idx % len(COLORS)],
            marker=MARKERS[idx % len(MARKERS)],
            label=label,
        )

    if args.logy:
        ax.set_yscale("log")

    ax.set_xlabel("m = n")
    ax.set_ylabel("GB/s")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    os.makedirs(os.path.dirname(args.output) or ".", exist_ok=True)
    fig.savefig(args.output, dpi=150)


if __name__ == "__main__":
    main()
