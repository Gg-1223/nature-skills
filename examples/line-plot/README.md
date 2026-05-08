# Manuscript line plot example

This example contains source data and an R-only plotting script for a publication-ready line chart.

## Data

The two-column source data are stored in `line_plot_data.csv`:

- `x`: index from 1 to 10
- `value`: measured value at each index

## Figure contract

- **Core conclusion:** values are low at x = 1–2, increase sharply from x = 3 onward, peak at x = 8, and remain elevated at x = 10.
- **Archetype:** quantitative grid, single-panel line plot.
- **Primary export:** editable SVG.
- **Secondary exports:** PDF for manuscript workflows and 300 dpi PNG for preview.

## Run

From the repository root:

```bash
Rscript examples/line-plot/draw_line_plot.R
```

The script writes outputs to `examples/line-plot/output/`:

- `line_plot.svg`
- `line_plot.pdf`
- `line_plot.png`
