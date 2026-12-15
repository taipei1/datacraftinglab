#!/usr/bin/env python3
"""Vykreslí ERD zdrojových dát a dimenzionálny model semestrálneho projektu."""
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
HEADER_ALT = "#7c2d12"
GRID = "#cbd5e1"
PK = "#b45309"
FK = "#0369a1"
ARROW = "#334155"


def draw_table(ax, x, top, width, title, columns, dashed=False, header_color=HEADER):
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
                     linewidth=0, facecolor="#94a3b8" if dashed else header_color,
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


def connect(ax, src, src_side, dst, dst_side, rad=0.08, label=None,
            src_off=0.5, dst_off=0.5, dashed=False):
    start = anchor(src, src_side, src_off)
    end = anchor(dst, dst_side, dst_off)
    patch = FancyArrowPatch(
        start, end,
        arrowstyle="-|>", mutation_scale=13,
        linewidth=1.6, color=ARROW,
        linestyle="--" if dashed else "-",
        connectionstyle=f"arc3,rad={rad}",
        shrinkA=2, shrinkB=2, zorder=1,
    )
    ax.add_patch(patch)
    if label:
        ax.text((start[0] + end[0]) / 2, (start[1] + end[1]) / 2 + 0.12, label,
                ha="center", va="center", fontsize=7.5, color=ARROW,
                bbox=dict(boxstyle="round,pad=0.15", facecolor="white",
                          edgecolor="none", alpha=0.9))


def legend(ax, x, y):
    ax.add_patch(Rectangle((x, y), 0.32, 0.2, facecolor=PK, edgecolor="none"))
    ax.text(x + 0.42, y + 0.1, "PK – primárny kľúč", va="center", fontsize=8.5)
    ax.add_patch(Rectangle((x + 2.2, y), 0.32, 0.2, facecolor=FK, edgecolor="none"))
    ax.text(x + 2.62, y + 0.1, "FK – cudzí kľúč", va="center", fontsize=8.5)


def source_erd():
    fig, ax = plt.subplots(figsize=(20, 13))
    ax.set_xlim(0, 20)
    ax.set_ylim(0, 13.6)
    ax.axis("off")

    categories = draw_table(ax, 0.4, 12.6, 4.2, "categories", [
        ("categoryid", "PK"), ("categoryname", ""), ("description", ""),
    ])
    suppliers = draw_table(ax, 5.2, 12.6, 4.4, "suppliers", [
        ("supplierid", "PK"), ("suppliername", ""), ("contactname", ""),
        ("address", ""), ("city", ""), ("postalcode", ""), ("country", ""),
        ("phone", ""),
    ])
    customers = draw_table(ax, 10.6, 12.6, 4.2, "customers", [
        ("customerid", "PK"), ("customername", ""), ("contactname", ""),
        ("address", ""), ("city", ""), ("postalcode", ""), ("country", ""),
    ])
    shippers = draw_table(ax, 15.0, 12.6, 4.2, "shippers", [
        ("shipperid", "PK"), ("shippername", ""), ("phone", ""),
    ])

    products = draw_table(ax, 5.2, 8.8, 4.4, "products", [
        ("productid", "PK"), ("productname", ""), ("supplierid", "FK"),
        ("categoryid", "FK"), ("unit", ""), ("price", ""),
    ])
    orders = draw_table(ax, 10.6, 8.8, 4.2, "orders", [
        ("orderid", "PK"), ("customerid", "FK"), ("employeeid", "FK"),
        ("orderdate", ""), ("shipperid", "FK"),
    ])
    employees = draw_table(ax, 15.0, 8.8, 4.2, "employees", [
        ("employeeid", "PK"), ("lastname", ""), ("firstname", ""),
        ("birthdate", ""), ("photo", ""), ("notes", ""),
    ])

    orderdetails = draw_table(ax, 7.8, 3.6, 4.6, "orderdetails", [
        ("orderdetailid", "PK"), ("orderid", "FK"), ("productid", "FK"),
        ("quantity", ""),
    ])

    connect(ax, products, "top", suppliers, "bottom", rad=0.0)
    connect(ax, products, "left", categories, "bottom", rad=-0.12)
    connect(ax, orders, "top", customers, "bottom", rad=0.0)
    connect(ax, orders, "right", employees, "left", rad=0.0)
    connect(ax, orders, "top", shippers, "bottom", rad=0.12, src_off=0.85, dst_off=0.25)
    connect(ax, orderdetails, "top", products, "bottom", rad=0.0, src_off=0.3)
    connect(ax, orderdetails, "top", orders, "bottom", rad=0.0, src_off=0.75)

    ax.text(0.4, 13.25, "Northwind – ERD zdrojovej dátovej štruktúry (bronze vrstva)",
            fontsize=17, fontweight="bold", color=INK, ha="left")
    ax.text(0.4, 12.92, "8 CSV tabuliek, oddeľovač ';', všetky stĺpce načítané ako TEXT",
            fontsize=10.5, color="#475569", ha="left")
    legend(ax, 0.4, 1.0)
    ax.text(0.4, 0.5, "Vzťahy: products → categories/suppliers, orders → customers/employees/shippers, "
                      "orderdetails → orders/products",
            fontsize=9, color="#475569", ha="left")

    fig.tight_layout()
    fig.savefig(OUT / "ERD_source.png", dpi=160, bbox_inches="tight",
                facecolor="white")
    plt.close(fig)


def dimensional_model():
    fig, ax = plt.subplots(figsize=(20, 13.4))
    ax.set_xlim(0, 20)
    ax.set_ylim(0, 13.6)
    ax.axis("off")

    dim_date = draw_table(ax, 0.4, 12.4, 5.4, "dim_date  (SCD 0)", [
        ("date_id", "PK"), ("full_date", ""), ("day", ""), ("month", ""),
        ("quarter", ""), ("year", ""), ("day_name", ""), ("month_name", ""),
        ("is_weekend", ""),
    ])
    dim_customer = draw_table(ax, 14.2, 12.4, 5.4, "dim_customer  (SCD 2)", [
        ("customer_id", "PK"), ("customer_name", ""), ("contact_name", ""),
        ("address", ""), ("city", ""), ("postal_code", ""), ("country", ""),
        ("valid_from", ""), ("valid_to", ""),
    ])
    dim_product = draw_table(ax, 0.4, 7.6, 5.4, "dim_product  (SCD 1)", [
        ("product_id", "PK"), ("product_name", ""), ("category_name", ""),
        ("supplier_name", ""), ("unit", ""), ("unit_price", ""),
    ])
    fact = draw_table(ax, 7.5, 9.3, 5.0, "fact_order_line", [
        ("order_detail_id", "PK"), ("order_id", ""), ("date_id", "FK"),
        ("customer_id", "FK"), ("product_id", "FK"), ("employee_id", "FK"),
        ("shipper_id", "FK"), ("quantity", ""), ("unit_price", ""),
        ("line_amount", ""), ("line_number", ""), ("order_total", ""),
        ("line_share_pct", ""), ("customer_line_rank", ""),
    ])
    dim_employee = draw_table(ax, 14.2, 8.4, 5.4, "dim_employee  (SCD 1)", [
        ("employee_id", "PK"), ("full_name", ""), ("last_name", ""),
        ("first_name", ""), ("birth_date", ""),
    ])
    dim_shipper = draw_table(ax, 7.7, 2.4, 4.6, "dim_shipper  (SCD 1)", [
        ("shipper_id", "PK"), ("shipper_name", ""), ("phone", ""),
    ])

    connect(ax, dim_date, "right", fact, "top", rad=-0.12, src_off=0.35, dst_off=0.2)
    connect(ax, dim_customer, "left", fact, "top", rad=0.12, src_off=0.35, dst_off=0.8)
    connect(ax, dim_product, "right", fact, "left", rad=0.0, src_off=0.7, dst_off=0.35)
    connect(ax, dim_employee, "left", fact, "right", rad=0.0, src_off=0.7, dst_off=0.65)
    connect(ax, dim_shipper, "top", fact, "bottom", rad=0.0)

    ax.text(0.4, 13.3, "Dimenzionálny model – Star Schema (gold vrstva)",
            fontsize=17, fontweight="bold", color=INK, ha="left")
    ax.text(0.4, 12.95, "1 faktová tabuľka na úrovni položky objednávky + 5 dimenzií",
            fontsize=10.5, color="#475569", ha="left")

    ax.text(14.2, 2.9,
            "dim_customer je SCD Type 2: aktuálny stav\n"
            "je riadok s valid_to IS NULL, celá história\n"
            "zmien je v dim_customer_history.",
            fontsize=9, color="#475569", ha="left", va="top",
            bbox=dict(boxstyle="round,pad=0.35", facecolor="#f1f5f9",
                      edgecolor="#cbd5e1"))
    ax.text(14.2, 1.7,
            "Window functions vo faktovej tabuľke:\n"
            "ROW_NUMBER, SUM() OVER, DENSE_RANK.",
            fontsize=9, color="#475569", ha="left", va="top",
            bbox=dict(boxstyle="round,pad=0.35", facecolor="#f1f5f9",
                      edgecolor="#cbd5e1"))
    legend(ax, 0.4, 1.1)
    ax.text(0.4, 0.5, "Metriky: quantity, unit_price, line_amount, order_total, line_share_pct, customer_line_rank",
            fontsize=9, color="#475569", ha="left")

    fig.tight_layout()
    fig.savefig(OUT / "dimensional_model.png", dpi=160, bbox_inches="tight",
                facecolor="white")
    plt.close(fig)


if __name__ == "__main__":
    source_erd()
    dimensional_model()
    print("created:", OUT / "ERD_source.png", OUT / "dimensional_model.png")
