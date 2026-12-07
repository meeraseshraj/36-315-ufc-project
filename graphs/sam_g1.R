

# ===========================================================================
# GRAPH 1 (Weeks 1-7, Lab 5: ECDF) - survival curves by division
# ===========================================================================
key <- profile |>
  mutate(lab = paste0(weight_class, "  (n = ", format(n, big.mark = ",", trim = TRUE), ")"),
         ypos = seq(50, 6, length.out = 11))

g1 <- ggplot(bouts3, aes(x = minutes, colour = weight_class)) +
  # complement of the ECDF: share of bouts still going at each elapsed minute
  stat_ecdf(aes(y = 100 * (1 - after_stat(y))), linewidth = 0.85) +

  # ---- in-panel ordered key (replaces an 11-item legend) ----
  # Swatches carry the colour encoding; the text is ink, because five of the
  # eleven division colours fall below 3:1 contrast on this background.
  annotate("text", x = 0.1, y = 56, label = "DIVISION, LIGHTEST TO HEAVIEST",
           hjust = 0, size = 3.1, colour = "grey35", fontface = "bold") +
  geom_segment(data = key, aes(x = 0.1, xend = 0.62, y = ypos, yend = ypos,
                               colour = weight_class),
               linewidth = 1.9, inherit.aes = FALSE) +
  geom_text(data = key, aes(x = 0.78, y = ypos, label = lab),
            hjust = 0, size = 3.4, colour = "#16212B", inherit.aes = FALSE) +

  # ---- A2: the plateau (the answer to "all the way up?") ----
  annotate("segment", x = 15.12, xend = 15.12, y = 37.9, yend = 39.4,
           colour = "grey20", linewidth = 0.6) +
  annotate("segment", x = 15.12, xend = 15.35, y = 38.65, yend = 38.65,
           colour = "grey20", linewidth = 0.6) +
  annotate("text", x = 15.45, y = 34, hjust = 0, vjust = 1, size = 3.3,
           colour = "grey10", lineheight = 1.05,
           label = paste0("THE ORDERING BREAKS DOWN
",
                          "Pooled: L. Heavy 38.9% vs Heavy 38.4%,
",
                          "no detectable gap (CI -6.1 to +7.0 pp).
",
                          "But the average hides a reversal -
",
                          "Heavy went the distance 31.5% in
",
                          "2010-19 and 50.0% in 2022-26, as its
",
                          "KO/TKO rate fell (see Question 2).")) +

  # ---- final bell marker ----
  annotate("segment", x = 15, xend = 15, y = 0, yend = 72,
           linetype = "dashed", colour = "grey60", linewidth = 0.4) +
  annotate("text", x = 14.85, y = 76, label = "15:00\nfinal bell", hjust = 1,
           size = 3.1, colour = "grey45", lineheight = 0.95) +

  scale_colour_manual(values = pal_div) +
  scale_x_continuous(breaks = c(0, 5, 10, 14.98), labels = c("0", "5", "10", "15")) +
  scale_y_continuous(breaks = seq(0, 100, 25), labels = function(x) paste0(x, "%")) +
  # stop just short of 15:00 so the ECDF's drop to zero at the bell is not drawn
  coord_cartesian(xlim = c(0, 14.98), ylim = c(0, 100), expand = FALSE, clip = "off") +
  labs(
    title = "Fight length tracks weight — until it stops at the top",
    subtitle = "Share of standard three-round UFC bouts still going, minute by minute. The right edge is the share reaching the final bell.",
    x = "Minutes elapsed", y = "Share of bouts still going",
    caption = paste0(
      "Standard three-round bouts with a recorded duration, Mar 2010 - Mar 2026: n = 5,837 of 6,400. 554 bouts (8.7%) lack a duration - 48% of 2020 and 40% of 2021,\n",
      "the empty-arena seasons - and 9 labelled three-round but ending in round 5 were dropped as miscoded. The three women's divisions are also among the four\n",
      "lightest, so gender and weight cannot be separated here.")
  ) +
  theme_bw(base_size = 13) +
  theme(legend.position = "none",
        plot.title = element_text(face = "bold", size = 16),
        plot.subtitle = element_text(colour = "grey30", size = 10.5),
        plot.caption = element_text(colour = "grey40", size = 7.5, hjust = 0),
        panel.grid.minor = element_blank(),
        panel.grid.major.x = element_blank(),
        panel.grid.major.y = element_line(colour = "grey92"),
        plot.margin = margin(10, 215, 10, 10))



