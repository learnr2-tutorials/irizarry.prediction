
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Introduction to Data Science (Part 2: Statistics and Prediction Algorithms) Tutorials

<!-- badges: start -->

[![R build
status](https://github.com/learnr2-tutorials/irizarry.prediction/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/irizarry.prediction/actions)
<!-- badges: end -->

Package website:
<https://learnr2-tutorials.github.io/irizarry.prediction/>

## About this package

**irizarry.prediction** is a collection of tutorials, one per chapter,
accompanying [*Introduction to Data Science: Statistics and Prediction
Algorithms Through Case
Studies*](https://rafalab.dfci.harvard.edu/dsbook-part-2/) (2nd edition,
Part 2) by Rafael A. Irizarry (companion to
**[irizarry.wrangling](https://github.com/learnr2-tutorials/irizarry.wrangling)**
for Part 1). Students work through each chapter’s statistical and
machine learning case studies in R, using AI to build an analysis in
their own Quarto document. Built with
**[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a
Quarto document rendered to a static web page.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/irizarry.prediction", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials
use, including **dslabs**, **caret**, **HistData**, and **Lahman**.
Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/).

## Suggested paths

- **Full Part 2 sequence:** Tutorials 1 through 32 in order across
  Summary Statistics (1–3), Probability (4–8), Statistical Inference
  (9–14), Linear Models (15–20), High-Dimensional Data (21–25), and
  Machine Learning (26–32).
- **Statistical inference & linear modeling:** Tutorials 1–20 for an
  applied probability, Bayesian/frequentist election-forecasting, and
  regression course.
- **High-dimensional & machine learning track:** Tutorials 21–32 for
  matrix algebra, PCA/SVD, MovieLens regularization and factor models,
  cross-validation, supervised algorithms, and clustering.

No tutorial relies on one-time setup done in another, so a course can
start anywhere on its path.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
`learnr2::run_tutorial()`, providing the short name of the tutorial and
the package name.

    learnr2::run_tutorial(name = "distributions",
                         package = "irizarry.prediction")

- *Distributions* (“distributions”). Chapter 1
  (`summaries/distributions.qmd`).
- *Numerical Summaries* (“numerical-summaries”). Chapter 2
  (`summaries/numerical-summaries.qmd`).
- *Comparing Groups* (“comparing-groups”). Chapter 3
  (`summaries/comparing-groups.qmd`).
- *Connecting Data and Probability* (“data-and-probability”). Chapter 4
  (`prob/connecting-data-and-probability.qmd`).
- *Discrete Probability* (“discrete-probability”). Chapter 5
  (`prob/discrete-probability.qmd`).
- *Continuous Probability* (“continuous-probability”). Chapter 6
  (`prob/continuous-probability.qmd`).
- *Random Variables* (“random-variables”). Chapter 7
  (`prob/random-variables.qmd`).
- *Sampling Models and the Central Limit Theorem*
  (“sampling-models-and-clt”). Chapter 8
  (`prob/sampling-models-and-clt.qmd`).
- *Estimates and Confidence Intervals* (“confidence-intervals”). Chapter
  9 (`inference/estimates-confidence-intervals.qmd`).
- *Data-Driven Models* (“data-driven-models”). Chapter 10
  (`inference/models.qmd`).
- *Bayesian Statistics* (“bayesian-statistics”). Chapter 11
  (`inference/bayes.qmd`).
- *Hierarchical Models* (“hierarchical-models”). Chapter 12
  (`inference/hierarchical-models.qmd`).
- *Hypothesis Testing* (“hypothesis-testing”). Chapter 13
  (`inference/hypothesis-testing.qmd`).
- *Bootstrap* (“bootstrap”). Chapter 14 (`inference/bootstrap.qmd`).
- *Introduction to Regression* (“regression”). Chapter 15
  (`linear-models/regression.qmd`).
- *The Linear Model Framework* (“linear-model-framework”). Chapter 16
  (`linear-models/linear-model-framework.qmd`).
- *Treatment Effect Models* (“treatment-effect-models”). Chapter 17
  (`linear-models/treatment-effect-models.qmd`).
- *Generalized Linear Models* (“generalized-linear-models”). Chapter 18
  (`linear-models/glm.qmd`).
- *Association Is Not Causation* (“association-not-causation”). Chapter
  19 (`linear-models/association-not-causation.qmd`).
- *Multivariable Regression* (“multivariable-regression”). Chapter 20
  (`linear-models/multivariable-regression.qmd`).
- *Working with Matrices in R* (“matrices-in-r”). Chapter 21
  (`highdim/matrices-in-R.qmd`).
- *Applied Linear Algebra* (“linear-algebra”). Chapter 22
  (`highdim/linear-algebra.qmd`).
- *Dimension Reduction* (“dimension-reduction”). Chapter 23
  (`highdim/dimension-reduction.qmd`).
- *Regularization* (“regularization”). Chapter 24
  (`highdim/regularization.qmd`).
- *Latent Factor Models* (“latent-factor-models”). Chapter 25
  (`highdim/latent-factor-models.qmd`).
- *Notation and Terminology* (“notation-and-terminology”). Chapter 26
  (`ml/notation-and-terminology.qmd`).
- *Performance Metrics* (“evaluation-metrics”). Chapter 27
  (`ml/evaluation-metrics.qmd`).
- *Conditional Expectations and Smoothing* (“conditionals-smoothing”).
  Chapter 28 (`ml/conditionals-and-smoothing.qmd`).
- *Resampling and Model Assessment* (“resampling-methods”). Chapter 29
  (`ml/resampling-methods.qmd`).
- *Supervised Learning Methods* (“supervised-learning”). Chapter 30
  (`ml/algorithms.qmd`).
- *Building Machine Learning Models* (“ml-in-practice”). Chapter 31
  (`ml/ml-in-practice.qmd`).
- *Unsupervised Learning: Clustering* (“clustering”). Chapter 32
  (`ml/clustering.qmd`).
