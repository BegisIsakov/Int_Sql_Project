# Intermediade SQL - Sales Analysis

## Overview
Analysis of customer behavior, retention, and lifetime value for an e-commerce company to improve customer retention and maximize revenue.

## Business Questions
1. **Customer Segmentation:** Who are our most valuable customers?
2. **Cohort Analysis:** How do different customer groups generate revenue?
3. **Retention Analysis:** Which customers haven't purchased recently?
## Analysis Approach

### 1. Customer Segmentation Analysis
- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid, and Low-value segments
- Calculated key metrics: total revenue

💻 Query: [1_customer_segmentation.sql](1_customer_segmentation.sql)

**📈 Visualization:**

<img src="images/1_customer_segmentation.png" widt="50%">

📊 **Key Findings:**
- High-value segment (25% of customers) drives 66% of revenue ($135.4M)
- Mid-value segment (50% of customers) generates 32% of revenue ($66.6M)
- Low-value segment (25% of customers) accounts for 2% of revenue ($4.3M)

💡 **Business Insights**
- High-Value (66% revenue): Offer premium membership program to 12,372 VIP customers, as losing one customer significantly impacts revenue
- Mid-Value (32% revenue): Create upgrade paths through personalized promotions, with potential $66.6M → $135.4M revenue opportunity
- Low-Value (2% revenue): Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency

### 2. Cohort Analysis
- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at a cohort level

💻 Query: [2_cohort_analysis.sql](\2_cohort_analysis.sql)

**📈 Visualization:**

![Cohort Analysis](/images/2_cohort_analysis.png)

📊 **Key Findings:**
- Revenue per customer shows an alarming decreasing trend over time
  - 2022–2024 cohorts are consistently performing worse than earlier cohorts
  - NOTE: Although net revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value

💡 **Business Insights** 
- Value extracted from customers is decreasing over time and needs further investigation.
- In 2023 we saw a drop in number of customers acquired, which is concerning.
- With both lowering LTV and decreasing customer acquisition, the company is facing a potential revenue decline.


### 3. Customer Retention
🖥️ Query: [3_retention_analysis.sql](3_retention_analysis.sql)

- Identified customers at risk of churning
- Analyzed last purchase patterns
- Calculated customer-specific metrics

**📈 Visualization:**

<img src="images/3_customer_churn_cohort_year.png" alt="Customer Churn by Cohort Year" style="width: 50%; height: auto;">

📊 **Key Findings:**
- **High Early Drop-Off:** Roughly 90% of customers become inactive within 2–3 years of their first purchase, leaving a core loyal base of only 8–10%.
- **Platform-Wide Challenge:** Churn rates remain nearly identical across every acquisition year, pointing to a broad customer experience or post-purchase engagement gap rather than a one-time market dip.
- **Urgent Need for Early Intervention:** Recent cohorts (2022–2023) are tracking along the exact same attrition curve, meaning targeted win-back campaigns within the first 6 months are critical to improving long-term retention.

💡 **Business Insights:**
- **Optimize Early Onboarding:** Focus retention budgets on the first 12–24 months by introducing milestone rewards, post-purchase check-ins, and tailored product recommendations to build repeat buying habits early.
- **Prioritize High-LTV Win-Backs:** Rather than running broad, costly re-engagement ads for all inactive users, segment previously high-spending churned customers for personalized comeback offers to maximize marketing ROI.
- **Deploy Automated Churn Triggers:** Monitor declining purchase frequency and time-since-last-order metrics to trigger automated outreach before customers cross the 6-month inactivity threshold.

## Strategic Recommendations

1. **Customer Value Optimization** (Customer Segmentation)
   - Launch a VIP loyalty program for the 12,372 high-value customers generating 66% of total revenue ($135.4M) to maximize retention
   - Build personalized upsell and cross-sell paths for the mid-value tier ($66.6M) to capture the $66.6M → $135.4M growth opportunity
   - Introduce targeted discounts and bundled offers for low-value buyers ($4.3M) to increase repeat order frequency

2. **Cohort Performance Strategy** (Cohort Analysis)
   - Roll out targeted re-engagement campaigns for declining 2022–2024 cohorts to reverse the downward trend in per-customer revenue
   - Audit acquisition channels and onboarding flows to address the 2023 customer acquisition drop and declining LTV
   - Replicate high-performing retention and pricing tactics from older, higher-LTV cohorts across newer customer groups

3. **Retention & Churn Prevention** (Customer Retention)
   - Concentrate retention efforts within the first 12–24 months using milestone rewards and post-purchase check-ins to reduce the ~90% multi-year churn rate
   - Set up automated behavioral triggers to flag slowing order frequency and intervene before customers hit the 6-month inactivity cutoff
   - Focus win-back ad spend specifically on lapsed high-LTV customers to maximize reactivation ROI

## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL, DBeaver, PGadmin
- **Visualization:** ChatGPT