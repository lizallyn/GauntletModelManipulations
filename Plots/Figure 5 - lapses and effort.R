# Oct 29 2026 changed points on the right panel of fig 5 to black instead of varied

library(reshape2)
library(paletteer)
library(ggplot2)
library(patchwork)
library(viridis)

times <- 500

# Gaps Lapses
read.gaps <- read.csv("Outputs/Reps_Fear_Effort_Lapses_range_gap.csv")
colnames(read.gaps) <- c("Iteration", "gaps")
gaps_range <- read.gaps$gaps

read.eaten <- read.csv("Outputs/Reps_Fear_Effort_Lapses_salmon_eaten_output.csv")
colnames(read.eaten) <- c("Iteration", "Eaten")
read.eaten$Value <- gaps_range
read.eaten$perc.Eaten <- read.eaten$Eaten / 10000 * 100

eaten_plot_gaps <- #plotEaten(read.eaten, "Days/Week = (1 - 7)", c(0, 4000), NULL)
  ggplot(data = read.eaten) + 
  geom_point(aes(x = Value, y = perc.Eaten), color = "black", size = 1.5) +
  # scale_color_viridis(discrete = F, option = "turbo") +
  ylim(c(0, 70)) +
  theme_classic(base_size = 12) + 
  theme(legend.position = "right") +
  labs(y = "% Run Consumed", x = "Lapse Length in Days", color = "Lapse\nLength\n(Days)")
eaten_plot_gaps


read.seals.base <- read.csv("Outputs/Reps_Fear_Effort_Lapses_gauntlet_seals_output.csv")
read.seals.base <- read.seals.base[-days,-2]
colnames(read.seals.base) <- c("Day", 1:times)
seals_for_plot_base <- melt(data = read.seals.base, id.vars = colnames(read.seals.base)[1], 
                            variable.name = "Iteration", value.name = "Gauntlet_Seals")
seals_for_plot_base$Lapse <- as.factor(read.gaps$gaps[match(seals_for_plot_base$Iteration, read.gaps$Iteration)])

# seals_plot_gaps <- plotSealsValue(seals_for_plot_base, "gaps = (1 - 21)", palette = "turbo",  c(0, 75))
seals_for_plot_base$Iteration <- as.numeric(seals_for_plot_base$Iteration)
seals_for_plot_base$Lapse <- as.numeric(seals_for_plot_base$Lapse)
seals_plot_gaps <-
  ggplot(data = seals_for_plot_base) +
  geom_line(aes(x = Day, y = Gauntlet_Seals, group = Iteration, color = Lapse),
            linewidth = 0.5, alpha = 0.75) +
  scale_color_viridis(discrete = F, option = "turbo") +
  ylim(0, 75) +
  theme_classic(base_size = 12) +
  theme(legend.position = "inside",
        legend.justification.inside = c(1, 1),
        legend.title =  element_text(hjust = 1),
        legend.text.position = "left") +
  labs(y = "Number of Seals at the Gauntlet", x = "Day", color = "Lapse Length\n in Days")
seals_plot_gaps

harvest_effort_lapses_plot <- (eaten_plot_gaps | seals_plot_gaps) +
  plot_layout(widths = c(2,3))
harvest_effort_lapses_plot

# ggsave(filename = "harvest_effort_lapses_plot_G-1.A0.3.png", device = "png",
#        path = "Plots/Plot Outputs",
#        width = 8, height = 4, units = "in",
#       plot = harvest_effort_lapses_plot)


