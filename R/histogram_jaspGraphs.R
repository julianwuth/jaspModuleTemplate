# Alternative solution using jaspGraphs::jaspHistogram
histogram_jaspGraphs <- function(jaspResults, dataset, options) {

  # Step 1: Generate random normal data
  .setSeedJASP(options)
  randomData <- rnorm(n = options[["n"]], mean = options[["mean"]], sd = options[["sd"]])

  # Step 2: Create an empty jaspPlot and assign it to jaspResults
  histogramPlot <- createJaspPlot(
    title  = gettext("Histogram"),
    width  = 480,
    height = 320
  )
  histogramPlot$dependOn(c("mean", "sd", "n", "setSeed", "seed", "bins"))
  histogramPlot$info <- gettext("A histogram of randomly generated normal data.")
  jaspResults[["histogramPlot"]] <- histogramPlot

  # Step 3: Build the histogram using jaspGraphs::jaspHistogram
  # This is a convenience wrapper that handles theming, range frames, and
  # optional density/rug overlays automatically.
  p <- jaspGraphs::jaspHistogram(
    x            = randomData,
    xName        = gettext("Value"),
    binWidthType = "manual",
    numberOfBins = options[["bins"]]
  )

  # Assign the finished plot object
  histogramPlot$plotObject <- p

  return()
}
