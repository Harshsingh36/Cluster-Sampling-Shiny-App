# Cluster Sampling – Estimation of Population Mean (R Shiny App)

  Overview
This R Shiny application demonstrates  estimation of the population mean using Cluster Sampling .  
The app determines the  required number of clusters  based on sampling bias (allowable error) and also calculates the  total cost and time of survey .  
A graphical  design of the experiment  is shown to visualize sample allocation across clusters.

  Objective
To estimate the population mean using  cluster sampling  by determining:
- Required number of clusters
- Total sample size
- Total survey cost
- Total survey time

  Methodology
The basic sample size formula for estimating the population mean is used:

\[
n = \frac{Z^2 \sigma^2}{d^2}
\]

Where:
- \( Z = 1.96 \) (95% confidence level)
- \( \sigma = 10 \) (assumed population standard deviation)
- \( d \) = allowable error (sampling bias)

The required number of clusters is calculated as:

\[
C = \left\lceil \frac{n}{M} \right\rceil
\]

Where:
- \( M \) = average cluster size

  Inputs
-  Total Population Size 
-  Average Cluster Size 
-  Sampling Bias (Allowable Error) 
-  Cost per Cluster 
-  Time per Cluster (hours) 

  Outputs
- Required number of clusters
- Total sample size
- Total survey cost
- Total survey
