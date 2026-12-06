#!/usr/bin/env python3
"""Vykreslí dimenzionálny model (Star Schema) projektu AmazonBooks."""
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch, Rectangle

OUT = Path(__file__).parent
ROW_H = 0.34
HEADER_H = 0.52

INK = "#0f172a"
BODY = "#ffffff"
HEADER = "#1e3a5f"
GRID = "#cbd5e1"
PK = "#b45309"
FK = "#0369a1"
ARROW = "#334155"


def draw_table(ax, x, top, width, title, columns, dashed=False):
    height = HEADER_H + ROW_H * len(columns)
    bottom = top - height
    body = FancyBboxPatch(
        (x, bottom), width, height,
        boxstyle="round,pad=0.02,rounding_size=0.08",
        linewidth=1.2 if not dashed else 1.0,
        linestyle="--" if dashed else "-",
        edgecolor=GRID if dashed else INK,
        facecolor=BODY,
        zorder=2,
    )
    ax.add_patch(body)
    head = Rectangle((x, top - HEADER_H), width, HEADER_H,
                     linewidth=0, facecolor="#94a3b8" if dashed else HEADER,
                     zorder=3)
    ax.add_patch(head)
    ax.text(x + width / 2, top - HEADER_H / 2, title, ha="center", va="center",
            color="white", fontsize=11, fontweight="bold", zorder=4)
    for i, (name, key) in enumerate(columns):
        y = top - HEADER_H - ROW_H * (i + 0.5)
        if i:
            ax.plot([x + 0.06, x + width - 0.06], [y + ROW_H / 2, y + ROW_H / 2],
                    color="#e2e8f0", linewidth=0.6, zorder=3)
        if key:
            ax.text(x + 0.12, y, key, ha="left", va="center", fontsize=7.5,
                    fontweight="bold", color=PK if key == "PK" else FK, zorder=4)
        ax.text(x + 0.56, y, name, ha="left", va="center", fontsize=9, color=INK,
                zorder=4)
    return {"x": x, "y": bottom, "w": width, "h": height, "top": top}


def anchor(box, side, offset=0.5):
    if side == "left":
        return box["x"], box["y"] + box["h"] * offset
    if side == "right":
        return box["x"] + box["w"], box["y"] + box["h"] * offset
    if side == "top":
        return box["x"] + box["w"] * offset, box["top"]
    return box["x"] + box["w"] * offset, box["y"]


def connect(ax, src, src_side, dst, dst_side, rad=0.0, src_off=0.5, dst_off=0.5,
            dashed=False):
    start = anchor(src, src_side, src_off)
    end = anchor(dst, dst_side, dst_off)
    ax.add_patch(FancyArrowPatch(
        start, end, arrowstyle="-|>", mutation_scale=13, linewidth=1.6,
        color=ARROW, linestyle="--" if dashed else "-",
        connectionstyle=f"arc3,rad={rad}", shrinkA=2, shrinkB=2, zorder=1,
    ))


def main():
    fig, ax = plt.subplots(figsize=(20, 13.4))
    ax.set_xlim(0, 20)
    ax.set_ylim(0, 13.6)
    ax.axis("off")

    dim_date = draw_table(ax, 0.4, 12.4, 5.4, "dim_date  (SCD 0)", [
        ("date_id", "PK"), ("full_date", ""), ("day", ""), ("month", ""),
        ("quarter", ""), ("year", ""), ("day_name", ""), ("month_name", ""),
        ("is_weekend", ""),
    ])
    dim_book = draw_table(ax, 14.2, 12.4, 5.4, "dim_book  (SCD 1)", [
        ("isbn", "PK"), ("title", ""), ("author", ""), ("release_year", ""),
        ("release_decade", ""), ("publisher", ""),
    ])
    fact = draw_table(ax, 7.6, 9.9, 5.0, "fact_rating", [
        ("rating_id", "PK"), ("date_id", "FK"), ("user_id", "FK"),
        ("isbn", "FK"), ("rating", ""), ("rating_ts", ""),
        ("book_avg_rating", ""), ("user_rating_count", ""),
        ("rating_rank", ""),
    ])
    dim_user = draw_table(ax, 0.4, 8.4, 5.4, "dim_user  (SCD 2)", [
        ("user_id", "PK"), ("full_name", ""), ("age", ""), ("age_group", ""),
        ("gender", ""), ("occupation_name", ""), ("education_name", ""),
        ("valid_from", ""), ("valid_to", ""),
    ])
    dim_history = draw_table(ax, 0.4, 4.4, 5.4, "dim_user_history  (SCD 2)", [
        ("user_id", "PK"), ("full_name", ""), ("age", ""), ("gender", ""),
        ("occupation_name", ""), ("education_name", ""), ("valid_from", ""),
        ("valid_to", ""), ("is_current", ""),
    ], dashed=True)

    connect(ax, dim_date, "right", fact, "top", rad=-0.12, src_off=0.35,
            dst_off=0.2)
    connect(ax, dim_book, "left", fact, "top", rad=0.12, src_off=0.35,
            dst_off=0.8)
    connect(ax, dim_user, "right", fact, "left", src_off=0.5, dst_off=0.35)
    connect(ax, dim_history, "top", dim_user, "bottom", dashed=True, rad=0.0)

    ax.text(0.4, 13.3, "AmazonBooks – dimenzionálny model (Star Schema)",
            fontsize=17, fontweight="bold", color=INK, ha="left")
    ax.text(0.4, 12.95,
            "1 faktová tabuľka na úrovni hodnotenia + 3 dimenzie",
            fontsize=10.5, color="#475569", ha="left")

    ax.text(14.2, 8.6,
            "dim_user je SCD Type 2 – aktuálny stav\n"
            "má valid_to IS NULL, celá história zmien\n"
            "je v dim_user_history (prerušovaný rám).",
            fontsize=9, color="#475569", ha="left", va="top",
            bbox=dict(boxstyle="round,pad=0.35", facecolor="#f1f5f9",
                      edgecolor="#cbd5e1"))
    ax.text(14.2, 5.4,
            "Window functions vo faktovej tabuľke:\n"
            "ROW_NUMBER, AVG() OVER, COUNT() OVER, RANK().\n"
            "Grain: jeden riadok = jedno hodnotenie knihy.",
            fontsize=9, color="#475569", ha="left", va="top",
            bbox=dict(boxstyle="round,pad=0.35", facecolor="#f1f5f9",
                      edgecolor="#cbd5e1"))
    ax.text(7.6, 0.6,
            "Metriky: rating, book_avg_rating, user_rating_count, rating_rank",
            fontsize=9, color="#475569", ha="left")

    fig.tight_layout()
    fig.savefig(OUT / "star_schema.png", dpi=160, bbox_inches="tight",
                facecolor="white")
    plt.close(fig)
    print("created:", OUT / "star_schema.png")


if __name__ == "__main__":
    main()
