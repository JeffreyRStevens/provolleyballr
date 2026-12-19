#' Extract Data from League One Volleyball Website
#'
#' This function scrapes team match-by-match and player season statistics for League One
#' Volleyball (LOVB) teams from the official LOVB website
#' <https://www.lovb.com>.
#'
#' @inheritParams get_stats
#'
#' @return A tibble containing team match-by-match or player season statistics.
#'
#' Team match data include:
#'   year, team, opponent, date, points, hitting_efficiency, kill_percentage, kills, attack_errors, attacks_blocked, attack_attempts, in_system_percentage, reception_errors, reception_attempts, service_aces, service_errors, opponent_in_system_percentage, service_attempts, blocks, block_touch_percentage, digs, dig_percentage, assists, setting_efficiency
#'
#' Player data include:
#'   year, team, number, player, points, matches_started, sets_started, sets_played, hitting_efficiency, kill_percentage, kills, attack_errors, attacks_blocked, attack_attempts, in_system_percentage, reception_errors, reception_attempts, service_aces, service_errors, opponent_in_system_percentage, service_attempts, blocks, block_touch_percentage, digs, dig_percentage, assists, setting_efficiency
#'
#' @inherit mlv_stats note
#'
#' @family statistics functions
#'
#' @examplesIf interactive()
#' # Get Omaha Supernovas 2024 match statistics
#' lovb_stats(team = "Omaha", year = 2025, level = "team")
#' lovb_stats(team = "Omaha", year = 2025, level = "player")
#'
#' @export
lovb_stats <- function(team = NULL, year = NULL, level = NULL) {
  teams <- provolleyballr::lovb_teams

  # Validate inputs
  check_match(name = "team", value = team, vec = teams$name)
  check_year(year = year, min = 2025)
  check_match(name = "level", value = level, vec = c("player", "team"))

  # Get team name and fix likely city name issues
  team_lower <- tolower(team)
  if (team_lower == "omaha" & year >= 2026) {
    team_lower <- "nebraska"
    team <- "Nebraska"
  }

  # For previous years, get data from pre-existing datasets
  current_year <- current_year()
  yr <- year
  tm <- team
  if (yr < current_year) {
    if (level == "team") {
      table <- provolleyballr::lovb_team_data |>
        dplyr::filter(.data$year == yr & .data$team == tm)
    } else {
      table <- provolleyballr::lovb_player_data |>
        dplyr::filter(.data$year == yr & .data$team == tm)
    }
    if (nrow(table) == 0) {
      cli::cli_warn(
        "No data available for {stringr::str_to_title(team)} in {year}."
      )
    } else {
      return(table)
    }
  } else {
    # For current year, scrape website
    # Get team name slug for URL
    slug <- teams$slug[which(team_lower == tolower(teams$name))]

    url <- paste0(
      "https://www.lovb.com/teams/",
      slug
    )

    # First check internet connection
    if (!curl::has_internet()) {
      message("No internet connection.")
      return(invisible(NULL))
    }

    tryCatch(
      # Open selenider_session and URL
      session <- selenider::selenider_session(
        "chromote",
        timeout = 10,
        options = selenider::chromote_options(headless = TRUE)
      ),
      error = function(cnd) {
        cli::cli_abort(
          "Unable to proceed. Ensure Google Chrome and the R package `selenider` are installed."
        )
      }
    )
    selenider::open_url(url = url)
    Sys.sleep(2)

    # Get page source
    page_html <- selenider::get_page_source()

    # Extract team or player stats
    if (level == "team") {
      table <- extract_lovb_team_stats(page_html, year = year) |>
        dplyr::filter(.data$opponent != "Totals") |>
        dplyr::mutate(year = year, team = team, .before = 1)
    } else {
      table <- extract_lovb_player_stats(page_html, year = year) |>
        dplyr::filter(.data$player != "Totals") |>
        dplyr::mutate(year = year, team = team, .before = 1)
    }
    return(table)
  }
}


extract_lovb_player_stats <- function(page_html, year = year) {
  # Extract data table

  data_table <- page_html |>
    rvest::html_elements(
      xpath = "/html/body/article/div[7]/section/div/div/div[2]/div[2]/div"
    ) |>
    rvest::html_element("table") |>
    rvest::html_table() |>
    as.data.frame()

  if (nrow(data_table) == 0) {
    cli::cli_abort("LOVB statsitics for {year} are not available at this time.")
  }

  names(data_table) <- c(
    "number",
    "player",
    "points",
    "matches_started",
    "sets_started",
    "sets_played",
    "hitting_efficiency",
    "kill_percentage",
    "kills",
    "attack_errors",
    "attacks_blocked",
    "attack_attempts",
    "in_system_percentage",
    "reception_errors",
    "reception_attempts",
    "service_aces",
    "service_errors",
    "opponent_in_system_percentage",
    "service_attempts",
    "blocks",
    "block_touch_percentage",
    "digs",
    "dig_percentage",
    "assists",
    "setting_efficiency"
  )
  player_table <- data_table |>
    dplyr::filter(!is.na(.data$number)) |>
    dplyr::mutate(
      dplyr::across(dplyr::everything(), ~ sub("\\%", "", x = .x)),
      dplyr::across(!"player", as.numeric),
      number = as.integer(.data$number)
    )

  selenider::close_session()

  return(player_table)
}

extract_lovb_team_stats <- function(page_html, year = year) {
  # Extract data table
  data_table <- page_html |>
    rvest::html_elements(
      xpath = "/html/body/article/div[7]/section/div/div/div[3]/div[2]/div"
    ) |>
    rvest::html_element("table") |>
    rvest::html_table() |>
    as.data.frame()

  if (nrow(data_table) == 0) {
    cli::cli_abort("LOVB statsitics for {year} are not available at this time.")
  }

  names(data_table) <- c(
    "blank",
    "opponent",
    "date",
    "points",
    "hitting_efficiency",
    "kill_percentage",
    "kills",
    "attack_errors",
    "attacks_blocked",
    "attack_attempts",
    "in_system_percentage",
    "reception_errors",
    "reception_attempts",
    "service_aces",
    "service_errors",
    "opponent_in_system_percentage",
    "service_attempts",
    "blocks",
    "block_touch_percentage",
    "digs",
    "dig_percentage",
    "assists",
    "setting_efficiency"
  )
  team_table <- data_table |>
    dplyr::select(!.data$blank) |>
    dplyr::filter(.data$points != "" & .data$points != "Points") |>
    dplyr::mutate(
      dplyr::across(dplyr::everything(), ~ sub("\\%", "", x = .x)),
      dplyr::across(-c("opponent", "date"), as.numeric)
    )

  selenider::close_session()

  return(team_table)
}
