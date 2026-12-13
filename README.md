# SQL Practice for Business Students

Learn SQL with **real business questions**: revenue, profit, best customers, monthly sales.
Made for students of business, management and digital business who want to practise SQL
on data that looks like a real company, not abstract examples.

> 🇩🇪 **Kurz auf Deutsch:** SQL-Übungen für BWL- und Wirtschaftsstudierende.
> Eine fiktive Firma, 20 Aufgaben in 5 Stufen, mit Lösungen. Kostenlos und offen für Beiträge.

## What's inside

| File | Content |
|------|---------|
| [`schema.sql`](schema.sql) | Tables of the fictional company *Hofer Office Supplies GmbH* |
| [`data.sql`](data.sql) | Sample data: 10 customers, 8 products, 15 orders |
| [`exercises.md`](exercises.md) | 20 business questions in 5 levels |
| [`solutions.sql`](solutions.sql) | Tested solutions |

## The company

*Hofer Office Supplies GmbH* sells office products to companies (B2B) and private customers (B2C)
in Germany, Austria and Switzerland.

```
customers (customer_id, company_name, city, country, segment, signup_date)
products  (product_id, product_name, category, unit_price, unit_cost)
orders    (order_id, customer_id, order_date, status)
order_items (order_id, product_id, quantity)
```

## Quick start

**Option 1: In the browser (no installation)**
1. Open [sqliteonline.com](https://sqliteonline.com) or [DB Fiddle](https://www.db-fiddle.com).
2. Paste `schema.sql`, then `data.sql`, and run.
3. Start with [`exercises.md`](exercises.md).

**Option 2: With SQLite on your computer**
```bash
sqlite3 shop.db < schema.sql
sqlite3 shop.db < data.sql
sqlite3 shop.db
```

## Levels

1. **Basics:** SELECT, WHERE, ORDER BY
2. **Aggregation:** COUNT, SUM, AVG, GROUP BY
3. **JOINs:** combining tables
4. **Business analysis:** profit, monthly revenue, B2B vs. B2C
5. **Advanced:** subqueries, window functions

## Contributing

Contributions are very welcome, especially from students. Ideas:
- New exercises (with a business question and a solution)
- German translation of the exercises
- Versions for PostgreSQL or MySQL
- More sample data or a second fictional company

See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## License

[MIT](LICENSE): free to use in courses, tutorials and self-study.
