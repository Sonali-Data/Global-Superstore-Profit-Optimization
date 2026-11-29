# 📊 Global E-Commerce Profit & Discount Optimization

![Dashboard Preview](dashboard_preview.png)

## 🎯 Business Problem
Despite achieving **$12.62M in Total Sales** and **$1.47M in Net Profit (~11.6% overall margin)** across 51,290+ global orders, significant profit leakage was occurring across specific categories, products, and discount tiers. The objective of this project was to identify the root causes of losses and recommend actionable pricing and shipping strategies.

---

## 🛠️ Tech Stack & Workflow
* **Python (Pandas):** Data cleaning, fixing encoding issues, removing redundant fields, statistical correlation analysis, and engineering `Profit_Margin` & `Order_Status` (Profit vs. Loss) flags.
* **MySQL:** Exploratory and deep-dive business querying using `GROUP BY`, `CASE WHEN`, `CTEs`, and `RANK()` window functions.
* **Power BI:** Built an interactive Executive Dashboard featuring dynamic slicers, KPIs, combo charts, and embedded business recommendations.

---

## 🔍 Key Data Insights
1. **The Discount Trap (`r = -0.316`):** Statistical correlation and SQL discount-band analysis revealed a strong negative relationship between discount and profit—orders with **discounts above 20%** consistently shift into net losses.
2. **Primary Loss-Making Category & Product:** **Furniture** carries the highest average discount among all categories, making **Tables** the largest loss-making sub-category, while **Technology (`Copiers` & `Phones`)** drives maximum profitability.
3. **Shipping Cost Burden:** Expedited delivery modes (`Same Day` & `First Class`) on bulky Furniture items significantly erode unit profit margins.

---

## 💡 Strategic Recommendations & Business Impact
* **Cap Discounts at 20%:** Enforce a strict **20% maximum discount cap** on Tables and low-margin products, requiring manager approval for higher discounts.
* **Product Bundling & Shipping Rules:** Bundle loss-making items (`Tables`) with high-margin accessories and set minimum order thresholds for `Same Day` shipping on heavy goods.
* **Projected Impact:** Eliminating unprofitable >20% discount transactions can lift overall net profit margin from **11.6% to ~14–15%**.
