library(gh)
library(lubridate)

# number of commits between two dates ----

get_commits_between_dates <- function(owner, repo, user, date_start, date_end, ...) {
  endpoint <- sprintf("/repos/%s/%s/commits?since=%s&until=%s", owner, repo, date_start, date_end)
  out <- gh(endpoint, ...)
  return(out)
}

out <- get_commits_between_dates(
  owner = "kevinrue",
  repo = "tendonhca",
  user = "kevinrue",
  date_start = "2025-05-09T00:00:01Z",
  date_end = "2025-08-31T23:59:59Z",
  per_page = 100)

message(length(out), " commits")

count_distinct_commit_dates <- function(commits) {
  extract_commit_date <- function(commit) {
    date <- as.Date(ymd_hms(commit$commit$committer$date))
    as.character(date)
  }
  commit_dates <- vapply(out, extract_commit_date, character(1))
  length(unique(commit_dates))
}

count_distinct_commit_dates(out)
