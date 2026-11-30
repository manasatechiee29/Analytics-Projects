# Python Data Visualization – Matplotlib, SciPy, Seaborn & Plotly

![Python](https://img.shields.io/badge/Language-Python-blue?logo=python)
![Jupyter](https://img.shields.io/badge/Platform-Jupyter%20Notebook-orange?logo=jupyter)
![Matplotlib](https://img.shields.io/badge/Visualization-Matplotlib-blue)
![SciPy](https://img.shields.io/badge/Scientific%20Computing-SciPy-8CAAE6)
![Seaborn](https://img.shields.io/badge/Visualization-Seaborn-4C72B0)
![Plotly](https://img.shields.io/badge/Visualization-Plotly-3F4F75)
![Status](https://img.shields.io/badge/Status-Active-success)

## Project Overview

Welcome to the **Python Data Visualization** repository!

This repository focuses on understanding and implementing different data visualization techniques using Python libraries such as Matplotlib, SciPy, Seaborn and Plotly.

The objective is to understand how raw datasets can be transformed into meaningful visual representations, statistical insights and interactive business visualizations.

This repository contains practical Python examples, Jupyter Notebook implementations, chart customization techniques and business-oriented use cases designed for aspiring Data Analysts, Business Analysts, Data Scientists and Python developers.

## Learning Objectives

- Understand the fundamentals of Data Visualization using Python.
- Explore different types of charts and their business applications.
- Learn chart creation and customization using Matplotlib.
- Understand scientific computing and statistical analysis using SciPy.
- Create statistical visualizations using Seaborn.
- Develop interactive charts using Plotly.
- Understand how different Python libraries support Exploratory Data Analysis (EDA).
- Apply visualization techniques to real-world business datasets.

## Technologies & Libraries

| Technology | Purpose |
|---|---|
| Python | Programming language |
| Jupyter Notebook | Interactive development environment |
| NumPy | Numerical computing |
| Pandas | Data manipulation and analysis |
| Matplotlib | Data visualization and chart customization |
| SciPy | Scientific computing and statistical analysis |
| Seaborn | Statistical data visualization |
| Plotly | Interactive data visualization |

## YouTube Tutorial Series

This repository is organized into five learning segments.

### Video Segment 01 – Introduction to Python Data Visualization

**Topics Covered:**
- What is Data Visualization?
- Importance of Data Visualization in Data Analytics.
- Introduction to different chart types.
- Line Charts
- Bar Charts
- Horizontal Bar Charts
- Scatter Plots
- Histograms
- Pie Charts and Donut Charts
- Area Charts
- Box Plots
- Violin Plots
- Heatmaps
- Pair Plots
- Introduction to Jupyter Notebook.
- Jupyter Notebook vs JupyterLab vs Google Colab vs VS Code.

### Video Segment 02 – Data Visualization Using Matplotlib

**Topics Covered:**
- What is Matplotlib?
- Introduction to Matplotlib Pyplot.
- Plotting using `plt.plot()`.
- Markers and marker customization.
- Line styles, colours and line widths.
- Chart titles and axis labels.
- Grid customization.
- Multiple charts using subplots.
- Scatter Plots.
- Vertical and Horizontal Bar Charts.
- Histograms.
- Pie Charts.
- Legends and chart formatting.
- Figure sizing and chart saving.

**Practical Business Applications:**
- Monthly Sales Analysis.
- Monthly Profit Analysis.
- Sales vs Profit Analysis.
- Sales Distribution.
- Business Performance Comparison.

### Video Segment 03 – Scientific & Statistical Analysis Using SciPy

**Topics Covered:**
- What is SciPy?
- Introduction to Scientific Computing.
- SciPy Modules:
  - `scipy.stats`
  - `scipy.optimize`
  - `scipy.interpolate`
  - `scipy.signal`
  - `scipy.linalg`
  - `scipy.integrate`
  - `scipy.spatial`
  - `scipy.fft`
- Descriptive Statistics.
- Normal Distribution.
- Probability Density Functions.
- Z-score Analysis.
- Pearson Correlation.
- Linear Regression.
- Hypothesis Testing.
- Interpolation.
- Visualizing SciPy results using Matplotlib.

**Practical Business Applications:**
- Sales Distribution Analysis.
- Statistical Outlier Investigation.
- Sales and Profit Correlation.
- Sales and Profit Regression.
- Comparative Sales Analysis.
- Missing Intermediate Value Estimation.

### Video Segment 04 – Statistical Visualization Using Seaborn & Plotly

#### Part A – Seaborn

**Topics Covered:**
- What is Seaborn?
- Introduction to Statistical Data Visualization.
- Line Plots.
- Bar Plots.
- Scatter Plots.
- Histograms.
- KDE Plots.
- Box Plots.
- Violin Plots.
- Heatmaps.
- Pair Plots.
- Count Plots.
- Regression Plots.
- Joint Plots.
- Markers, Colours and Customization.
- Subplots using Matplotlib and Seaborn.

**Practical Business Applications:**
- Category-wise Sales Analysis.
- Customer Spending Distribution.
- Profit Distribution.
- Business KPI Correlation.
- Exploratory Data Analysis.

#### Part B – Plotly

**Topics Covered:**
- What is Plotly?
- Introduction to Interactive Data Visualization.
- Interactive Line Charts.
- Interactive Bar Charts.
- Interactive Scatter Plots.
- Interactive Pie Charts.
- Interactive Box Plots.
- Hover Information.
- Zooming and Interactive Legends.
- Chart Layout Customization.
- Interactive Analytical Dashboards.

**Practical Business Applications:**
- Interactive Sales Dashboards.
- Ecommerce Analytics.
- Financial Data Visualization.
- Customer Behaviour Analysis.
- Business Performance Monitoring.

### Video Segment 05 – Conclusion: Choosing the Right Python Visualization Library

**Topics Covered:**
- Matplotlib vs SciPy vs Seaborn vs Plotly.
- Understanding the differences between visualization libraries.
- Choosing appropriate charts for business requirements.
- Combining Python libraries in analytics workflows.
- End-to-End Data Visualization Process.
- Practical Applications in Business Analytics.

## Project Dataset

**Dataset Name:** Retail Sales Analysis Dataset

The tutorial uses an illustrative retail sales dataset to demonstrate different visualization techniques.

| Column Name | Description |
|---|---|
| Month | Sales transaction month |
| Sales | Monthly sales revenue |
| Profit | Monthly profit |
| Orders | Number of customer orders |
| Category | Product category |

The dataset is used to demonstrate sales trends, profitability, category comparisons, statistical distributions and relationships between business metrics.

## Sample Python Code

### 1. Importing Libraries

```python
import numpy as np
import pandas as pd

import matplotlib.pyplot as plt
import scipy.stats as stats

import seaborn as sns
import plotly.express as px
```

### 2. Creating a Sample Dataset

```python
sales_data = {
    'Month': ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
    'Sales': [25000, 30000, 28000, 35000, 42000, 48000],
    'Profit': [5000, 6500, 5500, 8000, 9500, 12000],
    'Orders': [120, 145, 135, 160, 190, 220]
}

df = pd.DataFrame(sales_data)

print(df)
```

### 3. Matplotlib – Monthly Sales Trend

```python
plt.figure(figsize=(8,5))

plt.plot(
    df['Month'],
    df['Sales'],
    marker='o',
    color='blue',
    linewidth=2
)

plt.title('Monthly Sales Trend')
plt.xlabel('Month')
plt.ylabel('Sales Revenue')

plt.grid(True)
plt.show()
```

### 4. SciPy – Statistical Analysis

```python
from scipy.stats import describe

result = describe(df['Sales'])

print(result)
```

### 5. Seaborn – Sales Distribution

```python
plt.figure(figsize=(8,5))

sns.histplot(
    data=df,
    x='Sales',
    bins=5,
    kde=True
)

plt.title('Sales Distribution')
plt.show()
```

### 6. Plotly – Interactive Sales Chart

```python
fig = px.line(
    df,
    x='Month',
    y='Sales',
    markers=True,
    title='Interactive Monthly Sales Trend'
)

fig.show()
```

## End-to-End Python Analytics Workflow

The repository demonstrates how different Python libraries can work together in a business analytics project.

1. **Pandas:** Import, clean and prepare datasets.
2. **NumPy:** Perform numerical calculations.
3. **SciPy:** Perform scientific and statistical analysis.
4. **Matplotlib:** Create customized charts.
5. **Seaborn:** Explore statistical patterns and distributions.
6. **Plotly:** Build interactive visualizations.
7. **Business Analytics:** Interpret the results and derive actionable insights.

## Business Applications

| Business Domain | Analytical Application |
|---|---|
| Retail | Sales and profitability analysis |
| Ecommerce | Customer purchase behaviour |
| Banking | Financial performance analysis |
| Insurance | Claims distribution analysis |
| Human Resources | Employee salary and workforce analysis |
| Marketing | Campaign performance analysis |
| Supply Chain | Inventory and operational analysis |
| Finance | Revenue, expenses and financial trends |

## Repository Structure

```text
Python-Data-Visualization/
│
├── README.md
│
├── Video_01_Introduction_to_Data_Visualization/
│   └── chart_types_overview.ipynb
│
├── Video_02_Matplotlib/
│   ├── matplotlib_basics.ipynb
│   ├── line_charts.ipynb
│   ├── bar_charts.ipynb
│   ├── scatter_plots.ipynb
│   ├── histograms.ipynb
│   ├── pie_charts.ipynb
│   └── matplotlib_subplots.ipynb
│
├── Video_03_SciPy/
│   ├── scipy_statistics.ipynb
│   ├── normal_distribution.ipynb
│   ├── zscore_analysis.ipynb
│   ├── correlation_analysis.ipynb
│   ├── linear_regression.ipynb
│   └── hypothesis_testing.ipynb
│
├── Video_04_Seaborn_and_Plotly/
│   ├── seaborn_visualization.ipynb
│   ├── seaborn_heatmaps.ipynb
│   ├── seaborn_pairplots.ipynb
│   ├── seaborn_boxplots.ipynb
│   ├── plotly_interactive_charts.ipynb
│   └── plotly_business_visualizations.ipynb
│
├── Video_05_Conclusion/
│   └── python_visualization_workflow.ipynb
│
└── Dataset/
    └── retail_sales_analysis.csv
```

## Learning Outcomes

After completing this tutorial series, learners should be able to:

- Understand different data visualization techniques.
- Create customized charts using Matplotlib.
- Perform statistical analysis using SciPy.
- Create statistical visualizations using Seaborn.
- Develop interactive visualizations using Plotly.
- Work with Jupyter Notebook for Python-based analytics.
- Apply visualization techniques to business datasets.
- Communicate analytical findings through visual representations.

## Who Should Use This Repository?

- Aspiring Data Analysts.
- Business Analysts.
- Data Scientists.
- Python Developers.
- Students learning Python.
- Professionals working with business intelligence and analytics.
- Anyone interested in Data Visualization and Exploratory Data Analysis.

## Conclusion

Data Visualization is an important component of the data analytics lifecycle.

Matplotlib, SciPy, Seaborn and Plotly provide different capabilities that help analysts perform statistical calculations, explore datasets, create customized visualizations and develop interactive analytical solutions.

This repository serves as a practical learning reference for understanding Python Data Visualization and its applications across different business domains.

**Learn Python. Visualize Data. Discover Insights. Drive Better Decisions.**

---

**Repository Status:** Active Learning & Practical Implementation

**Primary Language:** Python

**Development Environment:** Jupyter Notebook
