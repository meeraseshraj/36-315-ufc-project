# Harrison | Weeks 1-7: calibration across experience gaps
harrison_matchup_levels <- c("Competitive (<65%)", "Clear favorite (65%+)")
harrison_colors <- setNames(c("#0072B2", "#BF5100"), harrison_matchup_levels)

harrison_data <- ufc |>
  filter(if_all(c(r_odds, b_odds, r_wins, r_losses, r_draw,
                  b_wins, b_losses, b_draw), is.finite),
         abs(r_odds) >= 100, abs(b_odds) >= 100) |>
  mutate(
    red_raw = if_else(r_odds < 0, abs(r_odds) / (abs(r_odds) + 100),
                      100 / (abs(r_odds) + 100)),
    blue_raw = if_else(b_odds < 0, abs(b_odds) / (abs(b_odds) + 100),
                       100 / (abs(b_odds) + 100))
  ) |>
  filter(red_raw != blue_raw) |>
  mutate(
    # Normalize both implied probabilities to remove the two-way margin.
    favorite_prob = pmax(red_raw, blue_raw) / (red_raw + blue_raw),
    favorite_is_red = red_raw > blue_raw,
    favorite_won = if_else(favorite_is_red, winner == "Red", winner == "Blue"),
    # The source records these wins, losses, and draws before the bout.
    red_fights = r_wins + r_losses + r_draw,
    blue_fights = b_wins + b_losses + b_draw,
    experience_gap = if_else(favorite_is_red, red_fights - blue_fights,
                             blue_fights - red_fights),
    total_experience = red_fights + blue_fights,
    error_pp = 100 * (favorite_won - favorite_prob),
    matchup = factor(if_else(favorite_prob < 0.65, harrison_matchup_levels[1],
                             harrison_matchup_levels[2]), levels = harrison_matchup_levels),
    year = lubridate::year(date)
  )

# Each point summarizes a five-fight band of experience gaps.
harrison_summary <- harrison_data |>
  mutate(gap_bin = 5 * round(experience_gap / 5)) |>
  group_by(matchup, gap_bin) |>
  summarize(error_pp = mean(error_pp), fights = n(), .groups = "drop") |>
  filter(fights >= 25)

# One callout per panel: the overall result the scatter is evidence for, so the
# eye is not left to average the extreme low-n bins by hand.
harrison_notes <- tibble::tibble(
  matchup  = factor(harrison_matchup_levels, levels = harrison_matchup_levels),
  gap_bin  = c(-26, 21),      # the free corner differs between panels
  hj       = c(0, 1),
  error_pp = c(-7.45, -7.45),
  label = c(
    paste0("CALIBRATED. Over all 3,335 bouts,
",
           "57.2% actual vs 58.0% priced:
",
           "a 0.9 point gap (p = 0.31)."),
    paste0("UNDERPRICED. Over all 3,365 bouts,
",
           "75.9% actual vs 73.7% priced:
",
           "+2.1 points (p = 0.004)."))
)

harrison_summary$error_pp_orig <- harrison_summary$error_pp

# The overall calibration miss per matchup type - the number the section is
# actually about, drawn as a line so it is a mark and not only prose.
harrison_means <- harrison_data |>
  dplyr::group_by(matchup) |>
  dplyr::summarise(mean_error = mean(error_pp), .groups = "drop")

g1 <- ggplot(harrison_summary, aes(x = gap_bin, y = error_pp, color = matchup)) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "grey45") +
  geom_hline(data = harrison_means, aes(yintercept = mean_error, colour = matchup),
             linewidth = 0.8, alpha = 0.55) +
  geom_point(aes(size = fights), alpha = 0.9) +
  geom_text(data = harrison_notes, aes(label = label, hjust = hj), vjust = 0,
            size = 3.1, lineheight = 1.05, colour = "grey15",
            show.legend = FALSE, inherit.aes = TRUE) +
  # Clamp to where the data actually are. The two bins outside this range
  # (29 and 30 fights) are drawn as triangles at the boundary and labelled.
  geom_point(data = transform(subset(harrison_summary, abs(error_pp) > 7),
                              error_pp = sign(error_pp) * 6.6),
             aes(size = fights), shape = 17, show.legend = FALSE) +
  geom_text(data = transform(subset(harrison_summary, abs(error_pp) > 7),
                             error_pp = sign(error_pp) * 6.6),
            aes(label = sprintf("%.0f pp, n=%d", error_pp_orig, fights),
                hjust = ifelse(gap_bin > 0, 1, 0)),
            vjust = 2.2, size = 3.0, colour = "grey35", show.legend = FALSE) +
  coord_cartesian(ylim = c(-7.6, 7.6)) +
  facet_wrap(~ matchup, nrow = 1) +
  scale_color_manual(values = harrison_colors, guide = "none") +
  scale_size_continuous(name = "Fights per point", range = c(2.3, 7)) +
  scale_x_continuous(breaks = seq(min(harrison_summary$gap_bin),
                                  max(harrison_summary$gap_bin), by = 5)) +
  labs(
    title = "UFC betting calibration by experience gap",
    subtitle = "Positive values mean favorites won more often than the odds implied",
    x = "Favorite's prior UFC fights minus underdog's (bin center)",
    y = "Actual minus predicted win rate (pp)",
    caption = "Five-fight bins with at least 25 bouts shown. Matchup groups use margin-adjusted odds."
  ) +
  theme_315()

