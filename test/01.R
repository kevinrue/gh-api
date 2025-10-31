library(gh)

username <- "kevinrue"

##
# Setup
##

usethis::create_github_token()

my_repos <- gh("GET /users/{username}/repos", username = username, .limit = Inf)
# my_repos
# my_repos[[1]]
# my_repos[[1]]$created_at
# my_repos[[1]]$name

tabulate_repo <- function(x) {
  data.frame(
    name = x$name,
    created_at = x$created_at,
    fork = x$fork
  )
}

View(do.call("rbind", lapply(my_repos, tabulate_repo)))

my_user <- gh("GET /users/{username}", username = username, .limit = Inf)
my_user

all_my_repos <- gh("GET /user/repos", username = username, .limit = Inf)
View(do.call("rbind", lapply(all_my_repos, tabulate_repo)))
