# **Customer Retention Analytics & Revenue Recovery**

## **Business Problem**

Businesses often focus heavily on customer acquisition while overlooking the impact of retention on long-term revenue stability. The objective of this project was to investigate revenue volatility, understand customer retention behavior, identify high-value customer segments, and estimate revenue recovery opportunities through customer re-engagement.

---

## **Dataset**

**Dataset:** Online Retail II Dataset

**Period:** December 2009 – December 2011

**Domain:** UK E-commerce

**Records:** \~500K transactions

**Tools Used:**

* PostgreSQL  
* Python (Pandas)  
* Power BI

---

## **Project Objectives**

The analysis aimed to answer the following business questions:

1. What factors contribute to revenue instability?  
2. How well are customers retained over time?  
3. Which customer segments drive long-term revenue?  
4. How much revenue is at risk due to customer churn?  
5. What revenue opportunities exist through customer reactivation?

---

# **Methodology**

## **1\. Data Cleaning**

Transactions were filtered to remove:

* Negative quantities  
* Negative unit prices  
* Missing customer IDs

Revenue was calculated as:

Revenue \= Quantity × Unit Price  
---

## **2\. Cohort Analysis**

Customers were grouped based on their first purchase month.

For each cohort:

* Cohort Month was identified.  
* Cohort Index (months since first purchase) was calculated.  
* Customer retention was measured.  
* Revenue retention was measured.

---

## **3\. Customer Segmentation**

Customers were segmented based on purchase behavior:

| Segment | Definition |
| ----- | ----- |
| One-Time | Single order |
| Occasional | 2–5 orders |
| Loyal | More than 5 orders |

---

## **4\. Churn Analysis**

Customers whose last purchase occurred at least three months before the end of the dataset were classified as Churned.

Remaining customers were classified as Active.

---

## **5\. Revenue Recovery Simulation**

A simple scenario analysis was performed assuming that 5% of churned customers could be reactivated.

---

# **Dashboard Structure**

## **Page 1 – Executive Overview**

### **Objective**

Understand overall revenue performance and customer trends.

### **Key Metrics**

* Total Revenue  
* Total Customers  
* Churn Rate  
* Average Retention Rate  
* Repeat Customer Percentage  
* Potential Revenue Recovery

### **Visuals**

* Monthly Revenue Trend  
* Repeat Customer Trend  
* Active vs Churned Revenue  
* Key Insight Summary

---

## **Page 2 – Cohort Retention Analysis**

### **Objective**

Understand retention behavior over time.

### **Visuals**

* Cohort Retention Heatmap  
* Customer Retention Curve  
* Revenue Retention Curve  
* Month-1 Retention by Cohort

### **Key Insight**

Revenue retention consistently exceeded customer retention, indicating that retained customers generated disproportionately higher revenue.

---

## **Page 3 – Customer Segmentation**

### **Objective**

Identify customer groups driving long-term revenue.

### **Visuals**

* Customer Share vs Revenue Share  
* Revenue Contribution by Segment  
* Average Revenue per Customer  
* Average Orders by Segment

### **Key Insight**

Loyal customers represented only 31.9% of customers but generated more than 80% of total revenue.

---

## **Page 4 – Revenue Recovery Opportunity**

### **Objective**

Estimate revenue leakage and recovery potential.

### **Visuals**

* Revenue at Risk  
* Customer Share vs Revenue Share by Status  
* Revenue Recovery Opportunity  
* Recovery Scenario Simulation

### **Key Insight**

A 5% customer reactivation scenario suggested approximately £208K in potential recoverable revenue.

---

# **Key Findings**

### **Retention**

* Average Month-1 retention represented the largest customer drop-off point.  
* Revenue retention remained consistently higher than customer retention.

### **Customer Segmentation**

* Loyal customers accounted for only 31.9% of customers.  
* Loyal customers generated 80.43% of total revenue.  
* One-Time customers represented over 30% of customers but contributed only 4.4% of revenue.

### **Churn**

* Churned customers represented 56.45% of customers.  
* Churned customers accounted for approximately £4.16M in historical revenue.

### **Revenue Opportunity**

* Reactivating 5% of churned customers could potentially recover approximately £208K in revenue.

---

# **Business Recommendations**

### **Improve Early Customer Engagement**

The largest customer loss occurred immediately after acquisition, making Month-1 retention the highest-impact opportunity.

---

### **Protect High-Value Customers**

Since Loyal customers generated over 80% of revenue, retaining these customers should be prioritized.

---

### **Convert One-Time Customers into Repeat Customers**

One-Time customers represented a large portion of the customer base but contributed relatively little revenue.

---

### **Implement Re-engagement Campaigns**

Targeted campaigns aimed at churned customers could provide a cost-effective revenue growth opportunity.

---

# **Limitations**

* Churn classification was inferred from historical purchase behavior.  
* Recovery simulations assume future customer value resembles historical averages.  
* Customer segmentation was based on order frequency rather than RFM analysis.  
* External factors such as promotions, seasonality, and customer acquisition channels were unavailable.

---

# **Future Improvements**

* RFM Segmentation  
* Customer Lifetime Value (CLV) Analysis  
* Predictive Churn Modeling  
* Time-Series Forecasting  
* Recommendation Systems

---

# **Repository Structure**

Customer-Retention-Analytics  
│  
 ── dashboard  
│      Customer\_Retention\_Analytics.pbix  
│  
├── sql  
│      01\_data\_cleaning.sql  
│      02\_cohort\_analysis.sql  
│      03\_customer\_segmentation.sql  
│      04\_revenue\_retention.sql  
│      05\_churn\_analysis.sql  
│      06\_repeat\_customer\_trend.sql  
│  
├── images  
│      page1\_executive\_overview.png  
│      page2\_cohort\_retention\_analysis.png  
│      page3\_customer\_segmentation.png  
│      page4\_revenue\_recovery\_opportunity.png  
│  
└── README.md

---

## **Technologies**

**PostgreSQL • Python • Pandas • Power BI**

