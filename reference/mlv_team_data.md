# Major League Volleyball Team Match Statistics

A dataset containing team match-by-match statistics for Major League
Volleyball (MLV) teams for the 2024-2026 seasons.

## Usage

``` r
mlv_team_data
```

## Format

A data frame with 616 rows and 14 variables:

- year:

  Season year

- team:

  Team name

- date:

  Match date

- opponent:

  Opposing team name

- result:

  Win/Loss result

- kills:

  Kills - successful attacks that result in a point

- assists:

  Assists - sets that lead directly to a kill

- service_aces:

  Service Aces - serves that result directly in a point

- blocks:

  Blocks - successful defensive plays at the net

- attack_attempts:

  Total attack attempts

- hitting_efficiency:

  Attack efficiency percentage

- digs:

  Digs - successful defensive plays

- digs_per_set:

  Digs per set

- sets_played:

  Sets played in the match

## Source

<https://mlvb.com>

## See also

Other datasets:
[`au_player_data`](https://jeffreyrstevens.github.io/provolleyballr/reference/au_player_data.md),
[`lovb_player_data`](https://jeffreyrstevens.github.io/provolleyballr/reference/lovb_player_data.md),
[`lovb_team_data`](https://jeffreyrstevens.github.io/provolleyballr/reference/lovb_team_data.md),
[`lovb_teams`](https://jeffreyrstevens.github.io/provolleyballr/reference/lovb_teams.md),
[`mlv_player_data`](https://jeffreyrstevens.github.io/provolleyballr/reference/mlv_player_data.md),
[`mlv_teams`](https://jeffreyrstevens.github.io/provolleyballr/reference/mlv_teams.md)

## Examples

``` r
head(mlv_team_data)
#> # A tibble: 6 × 14
#>    year team    date       opponent     result kills assists service_aces blocks
#>   <int> <chr>   <chr>      <chr>        <chr>  <int>   <int>        <int>  <int>
#> 1  2024 Atlanta 01/24/2024 atOmaha Sup… W         62      58            2     16
#> 2  2024 Atlanta 01/26/2024 atOrlando V… W         52      46            5     13
#> 3  2024 Atlanta 02/01/2024 vsSan Diego… W         43      40            6      9
#> 4  2024 Atlanta 02/09/2024 vsGrand Rap… L         52      52            2      9
#> 5  2024 Atlanta 02/12/2024 vsOrlando V… W         60      54            6     16
#> 6  2024 Atlanta 02/18/2024 atGrand Rap… L         66      62            3     11
#> # ℹ 5 more variables: attack_attempts <int>, hitting_efficiency <dbl>,
#> #   digs <int>, digs_per_set <dbl>, sets_played <int>
```
