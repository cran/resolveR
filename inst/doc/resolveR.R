## ----setup, include = FALSE---------------------------------------------------
# The code needs the RESOLVE engine library, which a CRAN check does not have: the chunks run when the
# site is built (build_site.R) and are shown, not run, everywhere else.
knitr::opts_chunk$set(collapse = TRUE, comment = "#>",
                      eval = nzchar(Sys.getenv("RESOLVE_DOCS_CACHE")))
if (nzchar(Sys.getenv("RESOLVE_DOCS_CACHE"))) {
  source(Sys.getenv("RESOLVE_DOCS_CACHE"))
  suppressPackageStartupMessages(library(resolveR))
}

## ----eval = FALSE-------------------------------------------------------------
# # install.packages("pak")
# pak::pak("gcol33/resolve/r")
# 
# # The RESOLVE engine library, downloaded once
# library(resolveR)
# resolve.install_backend()

## ----data---------------------------------------------------------------------
# library(resolveR)
# 
# plots <- read.csv(system.file("extdata", "plots.csv", package = "resolveR"))
# species <- read.csv(system.file("extdata", "species.csv", package = "resolveR"))
# head(plots, 3)
# head(species, 3)

## ----load---------------------------------------------------------------------
# dataset <- resolve.dataset.frame(
#   header = plots,
#   species = species,
#   roles = list(plot_id = "plot_id", species_id = "species",
#                abundance = "cover", genus = "genus", family = "family"),
#   targets = list(
#     elevation = list(column = "elevation", task = "regression"),
#     habitat = list(column = "habitat", task = "classification")
#   )
# )

## ----train--------------------------------------------------------------------
# resolve.manual_seed(42)
# fit <- resolve.train.dataset(dataset, verbose = FALSE)
# metrics <- fit$result$final_metrics
# round(unlist(metrics$elevation[c("mae", "rmse", "r2", "band_25")]), 3)
# round(metrics$habitat$accuracy, 3)

## ----predict------------------------------------------------------------------
# path <- file.path(tempdir(), "model.pt")
# resolve.save(fit$trainer, path)
# 
# predictor <- resolve.load(path)
# preds <- resolve.predict.dataset(predictor, dataset)
# head(data.frame(plot = preds$plot_ids,
#                 elevation = round(preds$predictions$elevation),
#                 observed = plots$elevation[match(preds$plot_ids, plots$plot_id)]))

