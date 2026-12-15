import argparse
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

COLORS = [
    "#E69F00",
    "#56B4E9",
    "#009E73",
    "#0072B2",
    "#D55E00",
    "#CC79A7",
    "#7F7F7F",
]
MARKERS = ["o", "s", "^", "v", "D", "P", "X"]
LINESTYLES = ["-", "--", "-.", ":", "-", "--", (0, (5, 1))]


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
    parser.add_argument("--reference", default="BLIS")
    parser.add_argument("--peak", type=float)
    parser.add_argument("--logy", action="store_true")
    parser.add_argument("-o", "--output", default="gemm.png")
    args = parser.parse_args()

    labels = args.labels or [
        os.path.splitext(os.path.basename(p))[0] for p in args.files
    ]
    if len(labels) != len(args.files):
        parser.error("number of labels must match number of files")

    fig, ax = plt.subplots(figsize=(8, 5))

    first = load(args.files[0])
    ax.plot(
        [r[0] for r in first],
        [r[2] for r in first],
        marker="x",
        linestyle="--",
        color="#000000",
        label=args.reference,
    )

    for idx, (path, label) in enumerate(zip(args.files, labels)):
        rows = load(path)
        ax.plot(
            [r[0] for r in rows],
            [r[4] for r in rows],
            color=COLORS[idx % len(COLORS)],
            marker=MARKERS[idx % len(MARKERS)],
            linestyle=LINESTYLES[idx % len(LINESTYLES)],
            label=label,
        )

    if args.peak is not None:
        ax.axhline(
            args.peak, linestyle=":", color="#000000", linewidth=2, label="peak"
        )
        if not args.logy:
            ax.set_ylim(0, args.peak * 1.02)

    if args.logy:
        ax.set_yscale("log")

    ax.set_xlabel("m = n = k")
    ax.set_ylabel("GFLOPS")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    os.makedirs(os.path.dirname(args.output) or ".", exist_ok=True)
    fig.savefig(args.output, dpi=150)


if __name__ == "__main__":
    main()
