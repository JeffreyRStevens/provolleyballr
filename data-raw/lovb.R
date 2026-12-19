# Create LOVB teams dataset for the package

lovb_teams <- data.frame(
  name = c(
    "Atlanta",
    "Austin",
    "Houston",
    "Madison",
    "Nebraska",
    "Omaha",
    "Salt Lake",
    "LA Orbit",
    "Miami",
    "Minnesota",
    "SF Signal"
  )
) |>
  dplyr::mutate(
    slug = c(
      "lovb-atlanta-volleyball",
      "lovb-austin-volleyball",
      "lovb-houston-volleyball",
      "lovb-madison-volleyball",
      "lovb-nebraska-volleyball",
      "lovb-nebraska-volleyball",
      "lovb-salt-lake-volleyball",
      "la-orbit",
      "lovb-miami-volleyball",
      "lovb-minnesota-volleyball",
      "sanfranciscosignal"
    ),
    first_year = as.integer(c(rep(2025, 7), rep(2027, 4)))
  ) |>
  dplyr::arrange(name)
usethis::use_data(lovb_teams, overwrite = TRUE)

# Create LOVB player data
# lovb_player_data <- group_stats(league = "LOVB", year = 2025, level = "player")
lovb_player_data_2025 <- read.csv("data-csv/lovb_player_data_2025.csv")
lovb_player_data_2026 <- read.csv("data-csv/lovb_player_data_2026.csv")
lovb_player_data <- dplyr::bind_rows(
  lovb_player_data_2025,
  lovb_player_data_2026
)
write.csv(lovb_player_data, "data-csv/lovb_player_data.csv", row.names = FALSE)
usethis::use_data(lovb_player_data, overwrite = TRUE)

# Create LOVB team data
# lovb_team_data <- group_stats(league = "LOVB", year = 2025, level = "team")
lovb_team_data_2025 <- read.csv("data-csv/lovb_team_data_2025.csv")
lovb_team_data_2026 <- read.csv("data-csv/lovb_team_data_2026.csv")
lovb_team_data <- dplyr::bind_rows(
  lovb_team_data_2025,
  lovb_team_data_2026
)
write.csv(lovb_team_data, "data-csv/lovb_team_data.csv", row.names = FALSE)
usethis::use_data(lovb_team_data, overwrite = TRUE)
