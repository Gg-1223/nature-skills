#!/usr/bin/env Rscript

# Publication-ready R line plot for manuscript use.
# Core conclusion: the measured value remains low at x = 1–2, then increases
# sharply and reaches a peak at x = 8 before a modest late decline.
# Archetype: quantitative grid; one panel supports the trend claim directly.

input_path <- "examples/line-plot/line_plot_data.csv"
output_dir <- "examples/line-plot/output"

if (!file.exists(input_path)) {
  stop("Input data file not found: ", input_path)
}

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

data <- read.csv(input_path)
required_columns <- c("x", "value")
missing_columns <- setdiff(required_columns, names(data))
if (length(missing_columns) > 0) {
  stop("Input data must contain columns: ", paste(required_columns, collapse = ", "))
}

if (!is.numeric(data$x) || !is.numeric(data$value)) {
  stop("Both x and value columns must be numeric.")
}

# Journal/export contract:
# - SVG is the primary editable vector output.
# - PDF is included for manuscript workflows.
# - PNG at 300 dpi is included only as a raster preview.
# - Source data are stored in line_plot_data.csv.

plot_line <- function() {
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)

  par(
    family = "sans",
    mar = c(3.2, 3.7, 0.7, 0.5),
    mgp = c(2.0, 0.55, 0),
    tcl = -0.25,
    las = 1,
    xaxs = "i",
    yaxs = "i"
  )

  line_colour <- "#0F4D92"
  point_fill <- "#FFFFFF"
  axis_colour <- "#272727"
  grid_colour <- "#E6E6E6"

  x_range <- range(data$x)
  y_upper <- ceiling(max(data$value) * 1.12)

  plot(
    data$x,
    data$value,
    type = "n",
    xlim = c(x_range[1], x_range[2]),
    ylim = c(0, y_upper),
    xlab = "Index",
    ylab = "Value",
    axes = FALSE,
    cex.lab = 0.9
  )

  axis(1, at = data$x, col = axis_colour, col.axis = axis_colour, lwd = 0.8, cex.axis = 0.78)
  axis(2, col = axis_colour, col.axis = axis_colour, lwd = 0.8, cex.axis = 0.78)
  box(bty = "l", col = axis_colour, lwd = 0.8)

  abline(h = axTicks(2), col = grid_colour, lwd = 0.5)

  lines(data$x, data$value, col = line_colour, lwd = 1.4)
  points(data$x, data$value, pch = 21, bg = point_fill, col = line_colour, lwd = 1.1, cex = 0.78)

  peak_index <- which.max(data$value)
  text(
    data$x[peak_index],
    data$value[peak_index] + y_upper * 0.055,
    labels = sprintf("Peak: %.2f", data$value[peak_index]),
    col = axis_colour,
    cex = 0.72,
    adj = c(0.5, 0)
  )
}

svg(file.path(output_dir, "line_plot.svg"), width = 3.5, height = 2.35, family = "sans")
plot_line()
dev.off()

pdf(file.path(output_dir, "line_plot.pdf"), width = 3.5, height = 2.35, family = "sans", useDingbats = FALSE)
plot_line()
dev.off()

png(file.path(output_dir, "line_plot.png"), width = 3.5, height = 2.35, units = "in", res = 300, type = "cairo")
plot_line()
dev.off()
