# Solution file for the histogram plotting exercise
histogram_solution <- function(jaspResults, dataset, options) {

  # Step 1: Generate random normal data
  .setSeedJASP(options)
  randomData <- rnorm(n = options[["n"]], mean = options[["mean"]], sd = options[["sd"]])

  # Step 2: Create an empty jaspPlot and assign it to jaspResults
  # This ensures the plot placeholder appears in the output even before we draw anything
  histogramPlot <- createJaspPlot(
    title  = gettext("Histogram"),
    width  = 480,
    height = 320
  )
  histogramPlot$dependOn(c("mean", "sd", "n", "setSeed", "seed", "bins"))
  histogramPlot$info <- gettext("A histogram of randomly generated normal data.")
  jaspResults[["histogramPlot"]] <- histogramPlot

  # Step 3: Build a ggplot histogram using jaspGraphs
  df <- data.frame(x = randomData)

  p <- ggplot2::ggplot(df, ggplot2::aes(x = x)) +
    ggplot2::geom_histogram(
      bins  = options[["bins"]],
      fill = "grey",
      color = "black"
    ) +
    ggplot2::xlab(gettext("Value")) +
    ggplot2::ylab(gettext("Count"))

  # Add JASP theme
  p <- p +
    jaspGraphs::geom_rangeframe() +
    jaspGraphs::themeJaspRaw()

  # Add nice x-axis
  xBreaks <- jaspGraphs::getPrettyAxisBreaks(range(randomData))
  p <- p + jaspGraphs::scale_x_continuous(breaks = xBreaks, limits = range(xBreaks))

  # Assign the finished plot object
  histogramPlot$plotObject <- p

  return()
}
