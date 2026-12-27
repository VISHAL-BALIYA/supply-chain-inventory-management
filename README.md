# Supply Chain Delivery Performance & Product Demand

I analysed 180,519 order items (65,752 orders, January 2015 to January 2018) from the DataCo dataset using Excel, PostgreSQL and Power BI. I wanted to find out how often deliveries run late, where it happens and which products are in demand.

## Dashboard
![Dashboard](power%20bi%20dashboard/dashboard.png)

## What I Did
- **Excel:** I cleaned and prepared the data
- **SQL (PostgreSQL):** I checked data quality and analysed KPIs, shipping, categories, markets and monthly trends
- **Power BI:** I built a one-page dashboard on delivery performance and product demand

## Headline KPIs
| Metric | Value |
|---|---|
| Total sales | 36.78M |
| Total profit | 3.97M (10.8% margin) |
| Orders | 65,752 |
| Units ordered | 384,079 |
| Late delivery rate* | 57.3% |

*Share of order items whose actual shipping days exceeded scheduled days, including cancelled shipments.

## What I Found
- **Late delivery is widespread:** 57.3% of order items took longer to ship than scheduled, and the monthly rate stayed between 55% and 59%.
- **Faster shipping modes miss their targets:** First Class was late for 100% of items (2 actual days against 1 scheduled) and Second Class for 79.7% (about 4 days against 2). Standard Class was lowest at 39.8%.
- **The problem is not limited to one area:** every market was close to 57%. Among regions, Central Africa was highest (60.7%) and Canada lowest (51.9%).
- **Demand and revenue differ:** Cleats led in units (73,734), while Fishing led in sales (6.93M).

## What I Recommend
- I would reset First Class and Second Class delivery promises to realistic times, or improve carrier capacity to meet them.
- I would review the fulfilment process across all markets first, since the delay is not mainly regional.
- I would track the late delivery rate by shipping mode every month against a set target.
- I would prioritise stock availability for high-demand categories (Cleats, Women's Apparel) and high-sales categories (Fishing).

## Dataset
[DataCo Smart Supply Chain for Big Data Analysis](https://data.mendeley.com/datasets/8gx2fvg2k6/5) (Mendeley Data, CC BY 4.0)
