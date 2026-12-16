import argparse
import os
import re

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np


def load(path):
    rows = []
    mr = nr = size = None
    inside = False
    with open(path) as f:
        for line in f:
            s = line.strip()
            m = re.match(r"%\s*MR=(\d+)\s+NR=(\d+)\s+size=(\d+)", s)
            if m:
                mr, nr, size = (int(x) for x in m.groups())
            m = re.search(r"m=n=k=(\d+),\s*MRxNR\s*=\s*(\d+)\s*x\s*(\d+)", s)
            if m:
                size, mr, nr = (int(x) for x in m.groups())
            if s.startswith("data"):
                inside = True
                continue
            if s.startswith("];"):
                inside = False
                continue
            if inside and s and not s.startswith("%"):
                values = [float(x) for x in s.split()]
                if len(values) == 8:
                    rows.append(
                        [values[1], values[2], values[5], values[6], values[7]]
                    )
                elif len(values) == 5:
                    rows.append(values)
    return np.array(rows), mr, nr, size


def edges(values):
    v = np.asarray(values, dtype=float)
    if len(v) == 1:
        return np.array([v[0] - 0.5, v[0] + 0.5])
    mids = (v[:-1] + v[1:]) / 2
    first = v[0] - (v[1] - v[0]) / 2
    last = v[-1] + (v[-1] - v[-2]) / 2
    return np.concatenate(([first], mids, [last]))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("file")
    parser.add_argument("--l1", type=float, default=32)
    parser.add_argument("--l2", type=float, default=512)
    parser.add_argument("--title")
    parser.add_argument("-o", "--output", default="mc_kc.png")
    args = parser.parse_args()

    data, mr, nr, size = load(args.file)
    mcs = np.unique(data[:, 0])
    kcs = np.unique(data[:, 1])

    grid = np.full((len(kcs), len(mcs)), np.nan)
    for mc, kc, _, gf, _ in data:
        grid[np.searchsorted(kcs, kc), np.searchsorted(mcs, mc)] = gf

    best = data[np.argmax(data[:, 3])]
    best_mc, best_kc, best_gf = int(best[0]), int(best[1]), best[3]
    best_kb = best_mc * best_kc * 8 / 1024

    fig, ax = plt.subplots(figsize=(8, 6))
    mesh = ax.pcolormesh(
        edges(mcs), edges(kcs), grid, cmap="viridis", shading="flat"
    )
    cbar = fig.colorbar(mesh, ax=ax)
    cbar.set_label("GFLOPS")

    mc_line = np.linspace(mcs.min(), mcs.max(), 400)
    ax.plot(
        mc_line,
        args.l1 * 1024 / (8 * mc_line),
        color="#000000",
        linestyle="--",
        linewidth=2.5,
        label=f"L1 cache size ({args.l1:g} KB)",
    )
    ax.plot(
        mc_line,
        args.l2 * 1024 / (8 * mc_line),
        color="#D55E00",
        linestyle="-.",
        linewidth=2.5,
        label=f"L2 cache size ({args.l2:g} KB)",
    )
    ax.plot(
        [best_mc],
        [best_kc],
        marker="o",
        markersize=9,
        markerfacecolor="#FFFFFF",
        markeredgecolor="#000000",
        markeredgewidth=2,
        linestyle="none",
        label=f"Best: MC={best_mc}, KC={best_kc} ({best_kb:.0f} KB), {best_gf:.1f} GFLOPS",
    )

    ax.set_xlim(edges(mcs)[0], edges(mcs)[-1])
    ax.set_ylim(edges(kcs)[0], edges(kcs)[-1])
    ax.set_xlabel("MC")
    ax.set_ylabel("KC")
    ax.set_title(args.title or f"m=n=k={size}, MRxNR = {mr} x {nr}")
    ax.legend(loc="upper right", framealpha=0.9)
    fig.tight_layout()
    os.makedirs(os.path.dirname(args.output) or ".", exist_ok=True)
    fig.savefig(args.output, dpi=150)


if __name__ == "__main__":
    main()
