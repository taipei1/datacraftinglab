#!/usr/bin/env python3
"""Vygeneruje 5 povinných a 1 doplnkový graf z reporting vrstvy dbt."""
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
    dbname="northwind_project",
)

QUERIES = {
    "revenue_by_month": """
        SELECT order_month::DATE, order_count, items_sold, revenue
        FROM dbt_reporting.rpt_revenue_by_month
        ORDER BY order_month;
    """,
    "top_products": """
        SELECT product_name, category_name, units_sold, revenue
        FROM dbt_reporting.rpt_top_products
        ORDER BY revenue DESC;
    """,
    "revenue_by_country": """
        SELECT country, order_count, revenue
        FROM dbt_reporting.rpt_revenue_by_country
        ORDER BY revenue DESC
        LIMIT 10;
    """,
    "top_customers": """
        SELECT customer_name, country, order_count, items_sold, revenue
        FROM dbt_reporting.rpt_top_customers
        ORDER BY revenue DESC;
    """,
    "revenue_by_category": """
        SELECT category_name, order_count, items_sold, revenue
        FROM dbt_reporting.rpt_revenue_by_category
        ORDER BY revenue DESC;
    """,
    "employee_sales": """
        SELECT full_name, order_count, revenue
        FROM dbt_reporting.rpt_employee_sales
        ORDER BY revenue DESC;
    """,
}


def fetch_all():
    with psycopg.connect(**DSN) as conn:
        with conn.cursor() as cur:
            return {name: cur.execute(sql).fetchall() for name, sql in QUERIES.items()}


def save_data(data):
    payload = {k: [[str(v) if not isinstance(v, (int, float)) else v for v in row] for row in rows]
               for k, rows in data.items()}
    (OUT / "query_results.json").write_text(
        json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8"
    )


def main():
    data = fetch_all()
    save_data(data)

    monthly = data["revenue_by_month"]
    products = data["top_products"]
    countries = data["revenue_by_country"]
    customers = data["top_customers"]
    categories = data["revenue_by_category"]
    employees = data["employee_sales"]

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

    # 4) Horizontálny stĺpcový graf – top 10 zákazníkov
    fig, ax = plt.subplots(figsize=(11, 6))
    cust_labels = [f"{r[0]} ({r[1]})" for r in customers]
    ax.barh(cust_labels[::-1], [float(r[4]) for r in customers][::-1], color="#7c3aed")
    ax.set_title("Northwind – top 10 zákazníkov podľa tržby", fontsize=13, weight="bold")
    ax.set_xlabel("Tržba (USD)")
    ax.grid(axis="x", alpha=0.3)
    fig.tight_layout()
    fig.savefig(OUT / "04_top_customers.png", dpi=160)
    plt.close(fig)

    # 5) Stĺpcový graf – tržby podľa kategórie produktov
    fig, ax = plt.subplots(figsize=(11, 5))
    ax.bar([r[0] for r in categories], [float(r[3]) for r in categories], color="#be123c")
    ax.set_title("Northwind – tržby podľa kategórie produktov", fontsize=13, weight="bold")
    ax.set_ylabel("Tržba (USD)")
    ax.grid(axis="y", alpha=0.3)
    ax.tick_params(axis="x", rotation=35)
    plt.setp(ax.get_xticklabels(), ha="right")
    fig.tight_layout()
    fig.savefig(OUT / "05_revenue_by_category.png", dpi=160)
    plt.close(fig)

    # 6) Doplnkový graf – tržby podľa zamestnanca
    fig, ax = plt.subplots(figsize=(11, 5))
    ax.bar([r[0] for r in employees], [float(r[2]) for r in employees], color="#0369a1")
    ax.set_title("Northwind – tržby podľa zamestnanca", fontsize=13, weight="bold")
    ax.set_ylabel("Tržba (USD)")
    ax.grid(axis="y", alpha=0.3)
    ax.tick_params(axis="x", rotation=20)
    plt.setp(ax.get_xticklabels(), ha="right")
    fig.tight_layout()
    fig.savefig(OUT / "06_employee_sales.png", dpi=160)
    plt.close(fig)

    print(json.dumps({k: len(v) for k, v in data.items()}, ensure_ascii=False))
    print("graphs:", sorted(p.name for p in OUT.glob("*.png")))


if __name__ == "__main__":
    main()
