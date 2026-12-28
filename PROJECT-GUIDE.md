# Project guide: irizarry.prediction

`irizarry.prediction` is a learnr2 tutorial package with one tutorial
per chapter of *Introduction to Data Science: Statistics and Prediction
Algorithms Through Case Studies* (2nd edition, Part 2) by Rafael A.
Irizarry, covering summary statistics, probability and Monte Carlo
simulation, frequentist and Bayesian statistical inference, linear and
generalized linear models, high-dimensional matrix methods (PCA, SVD,
regularization, and factor models), and machine learning with **caret**
and **dslabs**.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored.

## The source

**[*Introduction to Data Science: Statistics and Prediction Algorithms
Through Case
Studies*](https://rafalab.dfci.harvard.edu/dsbook-part-2/)** (2nd
edition, Part 2) by Rafael A. Irizarry. Its Quarto source is
[rafalab/dsbook-part-2](https://github.com/rafalab/dsbook-part-2),
organized into six parts with 32 numbered chapters (excluding unnumbered
Preface, Introduction, Part landing pages, and Recommended Reading
pages).

**License: [CC BY-NC-SA
4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)**, as stated in
`index.qmd`. The guide’s *copy and adapt* rules apply (§7, *The source’s
license*), under both SA and NC. Acknowledge in the last paragraph of
each tutorial’s Summary with:
`Many sentences in this tutorial come from the chapter, used under the book's [CC BY-NC-SA 4.0 license](https://creativecommons.org/licenses/by-nc-sa/4.0/).`

Each chapter’s tutorial:

| \# | Directory | Chapter | Source file |
|----|----|----|----|
| 1 | `distributions` | [Distributions](https://rafalab.dfci.harvard.edu/dsbook-part-2/summaries/distributions.html) | `summaries/distributions.qmd` |
| 2 | `numerical-summaries` | [Numerical Summaries](https://rafalab.dfci.harvard.edu/dsbook-part-2/summaries/numerical-summaries.html) | `summaries/numerical-summaries.qmd` |
| 3 | `comparing-groups` | [Comparing Groups](https://rafalab.dfci.harvard.edu/dsbook-part-2/summaries/comparing-groups.html) | `summaries/comparing-groups.qmd` |
| 4 | `data-and-probability` | [Connecting Data and Probability](https://rafalab.dfci.harvard.edu/dsbook-part-2/prob/connecting-data-and-probability.html) | `prob/connecting-data-and-probability.qmd` |
| 5 | `discrete-probability` | [Discrete Probability](https://rafalab.dfci.harvard.edu/dsbook-part-2/prob/discrete-probability.html) | `prob/discrete-probability.qmd` |
| 6 | `continuous-probability` | [Continuous Probability](https://rafalab.dfci.harvard.edu/dsbook-part-2/prob/continuous-probability.html) | `prob/continuous-probability.qmd` |
| 7 | `random-variables` | [Random Variables](https://rafalab.dfci.harvard.edu/dsbook-part-2/prob/random-variables.html) | `prob/random-variables.qmd` |
| 8 | `sampling-models-and-clt` | [Sampling Models and the Central Limit Theorem](https://rafalab.dfci.harvard.edu/dsbook-part-2/prob/sampling-models-and-clt.html) | `prob/sampling-models-and-clt.qmd` |
| 9 | `confidence-intervals` | [Estimates and Confidence Intervals](https://rafalab.dfci.harvard.edu/dsbook-part-2/inference/estimates-confidence-intervals.html) | `inference/estimates-confidence-intervals.qmd` |
| 10 | `data-driven-models` | [Data-Driven Models](https://rafalab.dfci.harvard.edu/dsbook-part-2/inference/models.html) | `inference/models.qmd` |
| 11 | `bayesian-statistics` | [Bayesian Statistics](https://rafalab.dfci.harvard.edu/dsbook-part-2/inference/bayes.html) | `inference/bayes.qmd` |
| 12 | `hierarchical-models` | [Hierarchical Models](https://rafalab.dfci.harvard.edu/dsbook-part-2/inference/hierarchical-models.html) | `inference/hierarchical-models.qmd` |
| 13 | `hypothesis-testing` | [Hypothesis Testing](https://rafalab.dfci.harvard.edu/dsbook-part-2/inference/hypothesis-testing.html) | `inference/hypothesis-testing.qmd` |
| 14 | `bootstrap` | [Bootstrap](https://rafalab.dfci.harvard.edu/dsbook-part-2/inference/bootstrap.html) | `inference/bootstrap.qmd` |
| 15 | `regression` | [Introduction to Regression](https://rafalab.dfci.harvard.edu/dsbook-part-2/linear-models/regression.html) | `linear-models/regression.qmd` |
| 16 | `linear-model-framework` | [The Linear Model Framework](https://rafalab.dfci.harvard.edu/dsbook-part-2/linear-models/linear-model-framework.html) | `linear-models/linear-model-framework.qmd` |
| 17 | `treatment-effect-models` | [Treatment Effect Models](https://rafalab.dfci.harvard.edu/dsbook-part-2/linear-models/treatment-effect-models.html) | `linear-models/treatment-effect-models.qmd` |
| 18 | `generalized-linear-models` | [Generalized Linear Models](https://rafalab.dfci.harvard.edu/dsbook-part-2/linear-models/glm.html) | `linear-models/glm.qmd` |
| 19 | `association-not-causation` | [Association Is Not Causation](https://rafalab.dfci.harvard.edu/dsbook-part-2/linear-models/association-not-causation.html) | `linear-models/association-not-causation.qmd` |
| 20 | `multivariable-regression` | [Multivariable Regression](https://rafalab.dfci.harvard.edu/dsbook-part-2/linear-models/multivariable-regression.html) | `linear-models/multivariable-regression.qmd` |
| 21 | `matrices-in-r` | [Working with Matrices in R](https://rafalab.dfci.harvard.edu/dsbook-part-2/highdim/matrices-in-R.html) | `highdim/matrices-in-R.qmd` |
| 22 | `linear-algebra` | [Applied Linear Algebra](https://rafalab.dfci.harvard.edu/dsbook-part-2/highdim/linear-algebra.html) | `highdim/linear-algebra.qmd` |
| 23 | `dimension-reduction` | [Dimension Reduction](https://rafalab.dfci.harvard.edu/dsbook-part-2/highdim/dimension-reduction.html) | `highdim/dimension-reduction.qmd` |
| 24 | `regularization` | [Regularization](https://rafalab.dfci.harvard.edu/dsbook-part-2/highdim/regularization.html) | `highdim/regularization.qmd` |
| 25 | `latent-factor-models` | [Latent Factor Models](https://rafalab.dfci.harvard.edu/dsbook-part-2/highdim/latent-factor-models.html) | `highdim/latent-factor-models.qmd` |
| 26 | `notation-and-terminology` | [Notation and Terminology](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/notation-and-terminology.html) | `ml/notation-and-terminology.qmd` |
| 27 | `evaluation-metrics` | [Performance Metrics](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/evaluation-metrics.html) | `ml/evaluation-metrics.qmd` |
| 28 | `conditionals-smoothing` | [Conditional Expectations and Smoothing](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/conditionals-and-smoothing.html) | `ml/conditionals-and-smoothing.qmd` |
| 29 | `resampling-methods` | [Resampling and Model Assessment](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/resampling-methods.html) | `ml/resampling-methods.qmd` |
| 30 | `supervised-learning` | [Supervised Learning Methods](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/algorithms.html) | `ml/algorithms.qmd` |
| 31 | `ml-in-practice` | [Building Machine Learning Models](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/ml-in-practice.html) | `ml/ml-in-practice.qmd` |
| 32 | `clustering` | [Unsupervised Learning: Clustering](https://rafalab.dfci.harvard.edu/dsbook-part-2/ml/clustering.html) | `ml/clustering.qmd` |

## What this package sets

- **Reference tutorial:** `inst/tutorials/distributions/`. Copy its
  patterns.
- **Data** comes from CRAN
  **[dslabs](https://cran.r-project.org/package=dslabs)** (`heights`,
  `murders`, `gapminder`, `polls_us_election_2016`,
  `research_funding_rates`, `mnist_27`, `read_mnist()`, `movielens`,
  `tissue_gene_expression`, `brca`, `olive`), **HistData**
  (`GaltonFamilies`), **Lahman** (`Teams`, `Batting`), **NHANES**, and
  **titanic**. Avoid `rafalib` (use standard **ggplot2** / base R) and
  ensure any MNIST or MovieLens computation uses fast subsets or
  [`dslabs::mnist_27`](https://rdrr.io/pkg/dslabs/man/mnist_27.html) /
  `movielens` so every tutorial renders quickly offline without network
  downloads.
- **Help-page exercises:** each of the first two tutorials (Chapters 1
  and 2) has exactly one help-page exercise (`?<dataset>`); Chapters 3
  to 32 have none.
- **Voice questions:** every tutorial has three
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`), usually
  one after each topic’s finished plot and one on a recent knowledge
  drop. The Introduction tells students to open the tutorial in Chrome
  or Edge.

## Departures from the guide

- **Unnumbered `intro.qmd`, part overviews, and `reading-*.qmd` pages
  omitted** (guide §7, *One tutorial per chapter*). Those short
  unnumbered pages hold brief part introductions or reading lists with
  no analyses of their own, so tutorial `ordering: 1..32` matches the
  book’s 32 numbered chapters (`1 Distributions` through
  `32 Unsupervised Learning: Clustering`), matching
  `irizarry.wrangling`.
