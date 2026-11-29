#!/usr/bin/env python3
"""Vygeneruje 3 grafy z reporting pohľadov dbt projektu northwind_dbt."""
import os
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import psycopg

OUT = Path(__file__).parent / "graphs"
OUT.mkdir(parents=True, exist_ok=True)

DSN = dict(
    host="localhost",
    port=5432,
    user="postgres",
    password=os.environ.get("PGPASSWORD", "postgres"),
    dbname="northwind_dbt",
)

QUERIES = {
    "01_revenue_by_month": """
        SELECT order_month::DATE, order_count, items_sold, revenue
        FROM dbt_reporting.rpt_revenue_by_month
        ORDER BY order_month;
    """,
    "02_top_products": """
        SELECT product_name, category_name, units_sold, revenue
        FROM dbt_reporting.rpt_top_products
        ORDER BY revenue DESC;
    """,
    "03_revenue_by_country": """
        SELECT country, order_count, revenue
        FROM dbt_reporting.rpt_revenue_by_country
        ORDER BY revenue DESC
        LIMIT 10;
    """,
}


def main():
    with psycopg.connect(**DSN) as conn:
        with conn.cursor() as cur:
            monthly = cur.execute(QUERIES["01_revenue_by_month"]).fetchall()
            products = cur.execute(QUERIES["02_top_products"]).fetchall()
            countries = cur.execute(QUERIES["03_revenue_by_country"]).fetchall()

    # 1) Čiarový graf – vývoj tržieb v čase
    fig, ax = plt.subplots(figsize=(11, 5))
    ax.plot([r[0] for r in monthly], [float(r[3]) for r in monthly],
            marker="o", color="#2563eb", linewidth=2)
    ax.set_title("Northwind – tržby podľa mesiaca objednávky", fontsize=13, weight="bold")
    ax.set_xlabel("Mesiac")
    ax.set_ylabel("Tržba (USD)")
    ax.grid(alpha=0.3)
    ax.tick_params(axis="x", rotation=45)
    fig.tight_layout()
    fig.savefig(OUT / "01_revenue_by_month.png", dpi=160)
    plt.close(fig)

    # 2) Stĺpcový graf – top 10 produktov podľa tržby
    fig, ax = plt.subplots(figsize=(11, 6))
    labels = [f"{r[0]} ({r[1]})" for r in products]
    ax.barh(labels[::-1], [float(r[3]) for r in products][::-1], color="#0f766e")
    ax.set_title("Northwind – top 10 produktov podľa tržby", fontsize=13, weight="bold")
    ax.set_xlabel("Tržba (USD)")
    ax.grid(axis="x", alpha=0.3)
    fig.tight_layout()
    fig.savefig(OUT / "02_top_products.png", dpi=160)
    plt.close(fig)

    # 3) Stĺpcový graf – tržby podľa krajiny zákazníka
    fig, ax = plt.subplots(figsize=(11, 5))
    ax.bar([r[0] for r in countries], [float(r[2]) for r in countries], color="#b45309")
    ax.set_title("Northwind – tržby podľa krajiny zákazníka (top 10)", fontsize=13, weight="bold")
    ax.set_ylabel("Tržba (USD)")
    ax.grid(axis="y", alpha=0.3)
    ax.tick_params(axis="x", rotation=45)
    fig.tight_layout()
    fig.savefig(OUT / "03_revenue_by_country.png", dpi=160)
    plt.close(fig)

    print("monthly:", monthly)
    print("products:", products)
    print("countries:", countries)
    print("graphs:", sorted(p.name for p in OUT.glob("*.png")))


if __name__ == "__main__":
    main()
