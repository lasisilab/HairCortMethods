# plot_config.R
# Configuration file for consistent plotting styles across all figures



# Color palettes ----
# Define colors for different experimental groups
group_colors <- c(
  "Std" = "#e5e4e4",
  "Std-B" = "gray30",
  "Standard" = "gray",
  "P10-SP-expect" = "#787a7b",
  "Paloma" = "#a0cbe8",
  "P20" = "#a0cbe8",
  "Subject 1" = "#a0cbe8",
  "Subject1-Spiked" = "#42c1d9",
  "P10-SP" = "#42c1d9",
  "P10" = "#d0cbe8",
  "P20-SP" = "#4793dd",

  "Tina" = "#59a14f",
  "Subject 3" = "#59a14f",
  "T20" = "#59a14f",
 # "T20" = "#59a14f",
  "T10" = "#21aa4f",
  "Subject 2" = "#d37295",
  "Shannon" = "#d37295",
  "S" = "#d37295",
  "Yemko" = "#f28e2b",
 "Subject 4" = "#f28e2b",
  "Y" = "#f28e2b",
  "Spike_ref8" = "#f08210",   #
  "Spike_ref9" = "#f1a911"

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
point_size <- 3
line_width <- 1
error_bar_width <- 0.2
alpha_set <- 0.15

# Out of curve blocks ----
block_out_low <-
  annotate("rect", xmin = -Inf, xmax = Inf,
           ymin = 0, ymax = 20,
           alpha = 0.2, fill = "gray80")
block_out_high <-
  annotate("rect", xmin = -Inf, xmax = Inf,
           ymin = 80, ymax = Inf,
           alpha = 0.2, fill = "gray80")
line_high <- geom_hline(yintercept = 80, linetype = "dashed", color = "gray80", linewidth = 0.6)
line_low <- geom_hline(yintercept = 20, linetype = "dashed", color = "gray80", linewidth = 0.6)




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
fig_width_single <- 4  # inches (single column)
fig_width_double <- 8    # inches (double column)
fig_height <- 7          # inches
fig_dpi <- 300           # resolution for publication




## # At the top of each script
#source("plot_config.R")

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
#
#
