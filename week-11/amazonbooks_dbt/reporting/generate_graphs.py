#!/usr/bin/env python3
"""Vygeneruje 5 vizualizácií z reporting vrstvy dbt projektu amazonbooks_dbt."""
import json
import os
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import psycopg

OUT = Path(__file__).parent.parent / "analyses" / "graphs"
OUT.mkdir(parents=True, exist_ok=True)

DSN = dict(
    host="localhost",
    port=5432,
    user="postgres",
    password=os.environ.get("PGPASSWORD", "postgres"),
    dbname="amazonbooks_project",
)

QUERIES = {
    "top_books": """
        SELECT title, author, rating_count, avg_rating
        FROM dbt_reporting.rpt_top_books
        ORDER BY avg_rating DESC, rating_count DESC;
    """,
    "age_groups": """
        SELECT age_group, rating_count, users_count, avg_rating
        FROM dbt_reporting.rpt_ratings_by_age_group
        ORDER BY age_group;
    """,
    "by_month": """
        SELECT rating_month::DATE, rating_count, users_count, avg_rating
        FROM dbt_reporting.rpt_ratings_by_month
        ORDER BY rating_month;
    """,
    "top_publishers": """
        SELECT publisher, rating_count, books_count, avg_rating
        FROM dbt_reporting.rpt_top_publishers
        ORDER BY rating_count DESC;
    """,
    "distribution": """
        SELECT rating, rating_count, share_pct
        FROM dbt_reporting.rpt_rating_distribution
        ORDER BY rating;
    """,
}


def fetch_all():
    with psycopg.connect(**DSN) as conn:
        with conn.cursor() as cur:
            return {name: cur.execute(sql).fetchall() for name, sql in QUERIES.items()}


def save_data(data):
    payload = {
        k: [[str(v) if not isinstance(v, (int, float)) else v for v in row] for row in rows]
        for k, rows in data.items()
    }
    (OUT / "query_results.json").write_text(
        json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8"
    )


def shorten(text, limit=38):
    return text if len(text) <= limit else text[: limit - 1] + "…"


def main():
    data = fetch_all()
    save_data(data)

    books = data["top_books"]
    ages = data["age_groups"]
    months = data["by_month"]
    publishers = data["top_publishers"]
    dist = data["distribution"]

    # 1) Top 10 kníh podľa priemerného hodnotenia
    fig, ax = plt.subplots(figsize=(11, 6))
    labels = [f"{shorten(r[0])} ({r[2]}×)" for r in books]
    ax.barh(labels[::-1], [float(r[3]) for r in books][::-1], color="#0f766e")
    ax.set_xlim(1, 5.5)
    ax.set_title("AmazonBooks – top 10 kníh podľa priemerného hodnotenia (min. 2 hodnotenia)",
                 fontsize=12, weight="bold")
    ax.set_xlabel("Priemerné hodnotenie")
    ax.grid(axis="x", alpha=0.3)
    fig.tight_layout()
    fig.savefig(OUT / "01_top_books.png", dpi=160)
    plt.close(fig)

    # 2) Hodnotenia podľa vekovej skupiny
    fig, ax1 = plt.subplots(figsize=(10, 5.5))
    x = [r[0] for r in ages]
    ax1.bar(x, [r[1] for r in ages], color="#2563eb", alpha=0.85,
            label="Počet hodnotení")
    ax1.set_ylabel("Počet hodnotení")
    ax1.set_xlabel("Veková skupina")
    ax1.grid(axis="y", alpha=0.3)
    ax2 = ax1.twinx()
    ax2.plot(x, [float(r[3]) for r in ages], color="#b45309", marker="o",
             linewidth=2, label="Priemerné hodnotenie")
    ax2.set_ylim(1, 5)
    ax2.set_ylabel("Priemerné hodnotenie")
    ax1.set_title("AmazonBooks – hodnotenia podľa vekovej skupiny", fontsize=12,
                  weight="bold")
    lines1, labels1 = ax1.get_legend_handles_labels()
    lines2, labels2 = ax2.get_legend_handles_labels()
    ax1.legend(lines1 + lines2, labels1 + labels2, loc="upper right")
    fig.tight_layout()
    fig.savefig(OUT / "02_ratings_by_age_group.png", dpi=160)
    plt.close(fig)

    # 3) Vývoj počtu hodnotení v čase
    fig, ax = plt.subplots(figsize=(11, 5))
    ax.plot([r[0] for r in months], [r[1] for r in months],
            marker="o", color="#7c3aed", linewidth=1.8)
    ax.set_title("AmazonBooks – počet hodnotení podľa mesiaca", fontsize=12,
                 weight="bold")
    ax.set_xlabel("Mesiac")
    ax.set_ylabel("Počet hodnotení")
    ax.grid(alpha=0.3)
    ax.tick_params(axis="x", rotation=45)
    fig.tight_layout()
    fig.savefig(OUT / "03_ratings_by_month.png", dpi=160)
    plt.close(fig)

    # 4) Top vydavateľstvá podľa počtu hodnotení
    fig, ax = plt.subplots(figsize=(11, 6))
    pub_labels = [shorten(r[0], 42) for r in publishers]
    ax.barh(pub_labels[::-1], [r[1] for r in publishers][::-1],
            color="#be123c")
    ax.set_title("AmazonBooks – top 10 vydavateľstiev podľa počtu hodnotení",
                 fontsize=12, weight="bold")
    ax.set_xlabel("Počet hodnotení")
    ax.grid(axis="x", alpha=0.3)
    fig.tight_layout()
    fig.savefig(OUT / "04_top_publishers.png", dpi=160)
    plt.close(fig)

    # 5) Rozloženie hodnotenia 1–5
    fig, ax = plt.subplots(figsize=(9, 5))
    bars = ax.bar([str(r[0]) for r in dist], [r[1] for r in dist],
                  color="#0369a1")
    for bar, row in zip(bars, dist):
        ax.text(bar.get_x() + bar.get_width() / 2, bar.get_height() + 40,
                f"{row[2]} %", ha="center", va="bottom", fontsize=9)
    ax.set_title("AmazonBooks – rozloženie hodnotenia 1–5", fontsize=12,
                 weight="bold")
    ax.set_xlabel("Hodnotenie")
    ax.set_ylabel("Počet hodnotení")
    ax.grid(axis="y", alpha=0.3)
    fig.tight_layout()
    fig.savefig(OUT / "05_rating_distribution.png", dpi=160)
    plt.close(fig)

    print(json.dumps({k: len(v) for k, v in data.items()}, ensure_ascii=False))
    print("graphs:", sorted(p.name for p in OUT.glob("*.png")))


if __name__ == "__main__":
    main()
