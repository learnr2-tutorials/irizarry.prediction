tutorial_names <- function() {
  learnr2::available_tutorials(package = "irizarry.prediction")$name
}

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "irizarry.prediction")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "irizarry.prediction")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_equal(nrow(tutorials), 32L)
  expect_true(all(tutorials$format == "quarto"))
})

test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "irizarry.prediction")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran()
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "irizarry.prediction", render = !is.null(quarto::quarto_path())
  ))
})

test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "irizarry.prediction")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("irizarry.prediction", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

test_that("tutorials follow the book-text, caching, and help-page rules", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    chapter <- as.integer(sub(".*ordering:\\s*", "",
                              grep("^\\s+ordering:", lines, value = TRUE)[1]))

    expect_true(any(grepl("rafalab.dfci.harvard.edu/dsbook-part-2", lines, fixed = TRUE)),
                label = paste(name, "links the book"))
    expect_true(any(grepl("CC BY-NC-SA 4.0 license", lines, fixed = TRUE)),
                label = paste(name, "acknowledges the book's license"))
    expect_false(any(grepl("cache: true|analysis_cache", lines)),
                 label = paste(name, "does no caching"))
    expect_false(any(grepl("^#\\| fig-(width|height):", lines)),
                 label = paste(name, "sets no hidden figure size"))
    expect_equal(sum(grepl("run \\?[A-Za-z]", lines)),
                 if (chapter <= 2) 1 else 0,
                 label = paste(name, "help-page exercises"))
  }
})

test_that("screenshot questions accept an image", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    text <- paste(tutorial_lines(name), collapse = "\n")
    calls <- unlist(regmatches(
      text, gregexpr("learnr2::question\\(\n.*?\n\\)\n", text, perl = TRUE)
    ))
    shots <- calls[grepl("screenshot", calls)]
    expect_true(all(grepl("allow_image = TRUE", shots, fixed = TRUE)),
                label = paste(name, "screenshot questions set allow_image"))
  }
})

test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    contents <- paste(tutorial_lines(name), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})
