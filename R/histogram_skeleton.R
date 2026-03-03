# Skeleton file for the histogram plotting exercise
# Students: Fill in the parts marked with TODO
histogram <- function(jaspResults, dataset, options) {

  # Step 1: Generate random normal data
  # Use set.seed() for reproducibility, then generate data with rnorm()
  # Available options: options[["n"]], options[["mean"]], options[["sd"]]
  # The seed is set via the SetSeed{} QML component and .setSeedJASP() 
  # (https://github.com/jasp-stats/jaspBase/blob/836023e9f57d39427fc805fb0f4bb2e48a838d56/R/common.R#L777)
  .setSeedJASP(options)
  randomData <- rnorm(n = options[["n"]], mean = options[["mean"]], sd = options[["sd"]])

  # Step 2: Create an empty jaspPlot and assign it to jaspResults
  # TODO: Create a jaspPlot using createJaspPlot()
  #   - Set a title (e.g., "Histogram")
  #   - Set width and height
  histogramPlot <- createJaspPlot(
    # TODO: fill in the arguments
  )

  # TODO: Set dependencies so the plot refreshes when options change
  # Hint: use histogramPlot$dependOn(c(...)) with the relevant option names
  histogramPlot$dependOn( ) # TODO: add option names

  # TODO: Assign the plot to jaspResults using a key name
  jaspResults[["histogramPlot"]] <- histogramPlot

  # Step 3: Build a ggplot histogram using jaspGraphs
  # TODO: Create a data.frame from the random data
  df <- data.frame(x = randomData)

  # TODO: Build the histogram using ggplot2
  # Hints:
  #   - Use ggplot2::ggplot(df, ggplot2::aes(x = x))
  #   - Add ggplot2::geom_histogram() with bins = options[["bins"]]
  #   - Add axis labels with ggplot2::xlab() and ggplot2::ylab()
  #   - Pro tip: Use jaspGraphs::jaspHistogram() for a convenient wrapper that handles theming and overlays 
  #     (see: https://jasp-stats.github.io/jaspGraphs/reference/jaspHistogram.html)
  p <- # TODO: your ggplot code here

  # TODO: Apply the JASP theme using jaspGraphs
  # Hints:
  #   - Add jaspGraphs::geom_rangeframe()
  #   - Add jaspGraphs::themeJaspRaw()
  #   - Optionally, add nice x-axis breaks with jaspGraphs::getPrettyAxisBreaks() and jaspGraphs::scale_x_continuous()
  #   - If you used jaspGraphs::jaspHistogram(), theming and range frames are already handled for you, so you can skip this step in that case
  p <- # TODO: add JASP theming

  # TODO: Assign the finished plot to the jaspPlot object
  # Hint: histogramPlot$plotObject

  return()
}
