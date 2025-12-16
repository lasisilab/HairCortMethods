# plot_config.R
# Configuration file for consistent plotting styles across all figures



# Color palettes ----
# Define colors for different experimental groups
group_colors <- c(
  "Std" = "#1f77b4",      # blue
  "Paloma" = "#ff7f0e",  # orange
  "Tina" = "#2ca02c",  # green
 # "Shannon" = "#d62728"   # red
  "Spike" = "#d62728"   # red
)

# Alternative: colorblind-friendly palette
cb_colors <- c(
  "Control" = "#000000",      # black
  "Treatment A" = "#E69F00",  # orange
  "Treatment B" = "#56B4E9",  # sky blue
  "Treatment C" = "#009E73",  # bluish green
  "Treatment D" = "#F0E442",  # yellow
  "Treatment E" = "#0072B2",  # blue
  "Treatment F" = "#D55E00",  # vermillion
  "Treatment G" = "#CC79A7"   # reddish purple
)

# Shape definitions ----
group_shapes <- c(
  "0" = 16,        # filled circle
  "1" = 8    # filled triangle
 )

# Line types ----
group_linetypes <- c(
  "Control" = "solid",
  "Treatment A" = "dashed",
  "Treatment B" = "dotted",
  "Treatment C" = "dotdash"
)

# Size definitions ----
point_size <- 2
line_width <- 1
error_bar_width <- 0.2


# Out of curve blocks ----
block_out_low <-
  annotate("rect", xmin = -Inf, xmax = Inf, ymin = 0, ymax = 20,
           alpha = 0.2, fill = "gray70")
block_out_high <- annotate("rect", xmin = -Inf, xmax = Inf, ymin = 80, ymax = Inf,
         alpha = 0.2, fill = "gray70")
line_high <- geom_hline(yintercept = 80, linetype = "dashed", color = "gray", linewidth = 0.8)
line_low <- geom_hline(yintercept = 20, linetype = "dashed", color = "gray", linewidth = 0.8)




# Theme settings ----
# Base theme for all plots
base_theme <- theme_minimal() +
  theme(
    axis.title = element_text(size = 12, face = "bold"),
    axis.text = element_text(size = 10),
    legend.title = element_text(size = 11, face = "bold"),
    legend.text = element_text(size = 10),
    panel.grid.minor = element_blank(),
    strip.text = element_text(size = 11, face = "bold")
  )

# Publication-ready theme (higher DPI, specific dimensions)
pub_theme <- theme_classic() +
  theme(
    axis.title = element_text(size = 14, face = "bold"),
    axis.text = element_text(size = 12),
    legend.title = element_text(size = 13, face = "bold"),
    legend.text = element_text(size = 11),
    legend.position = "right",
    strip.background = element_blank(),
    strip.text = element_text(size = 13, face = "bold")
  )

# Figure dimensions for saving ----
fig_width_single <- 3.5  # inches (single column)
fig_width_double <- 7    # inches (double column)
fig_height <- 3          # inches
fig_dpi <- 300           # resolution for publication




## # At the top of each script
#source("plot_config.R")
#library(ggplot2)

# Create a plot using your configured styles
#ggplot(data, aes(x = time, y = value, color = group, shape = group)) +
#  geom_point(size = point_size) +
#  scale_color_manual(values = group_colors) +
#  scale_shape_manual(values = group_shapes) +
# base_theme +
#  labs(x = "Time (hours)", y = "Response")

# Save with consistent dimensions
#ggsave("figure1.png",
#       width = fig_width_single,
#       height = fig_height,
#       dpi = fig_dpi)
