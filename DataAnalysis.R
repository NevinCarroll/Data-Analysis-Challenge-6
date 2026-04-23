library(dplyr)

Institutions = read.csv("Institutions.csv")
Teams = read.csv("Teams.csv")

InstituionsTeamsJoin = inner_join(Teams, Institutions, 
                                  by = c("Institution.ID" = "ID"))

# 1. Average team amount per institution
avg_teams <- InstituionsTeamsJoin %>%
  group_by(Name) %>%
  summarise(TeamCount = n()) %>%
  summarise(TeamMean = mean(TeamCount))

# 2. Team counts per institution (sorted)
team_counts <- InstituionsTeamsJoin %>%
  group_by(Name) %>%
  summarise(TeamCount = n()) %>%
  arrange(desc(TeamCount))

# 3. Institutions with Outstanding Winner teams
outstanding <- InstituionsTeamsJoin %>%
  filter(Ranking == "Outstanding Winner") %>%
  distinct(Name) %>%
  arrange(Name)

# 4. US teams with Meritorious or better
us_meritorious <- InstituionsTeamsJoin %>%
  filter(Country == "USA" & 
           Ranking %in% c("Meritorious", "Finalist", "Outstanding Winner")) %>%
  distinct(Name) %>%
  arrange(Name)

# ---- WRITE TO FILE ----
sink("output.txt")

cat("Average number of teams per institution:\n")
print(avg_teams)

cat("\n\nInstitutions with most teams:\n")
print(team_counts)

cat("\n\nInstitutions with Outstanding teams:\n")
print(outstanding)

cat("\n\nUS institutions with Meritorious or better:\n")
print(us_meritorious)

sink()
