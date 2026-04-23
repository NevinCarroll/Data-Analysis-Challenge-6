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

sink("results.txt")

cat("====================================\n")
cat("   ANALYSIS RESULTS\n")
cat("====================================\n\n")

# 1. Average
cat("1. Average Teams per Institution\n")
cat("------------------------------------\n")
cat(sprintf("Average number of teams: %.2f\n\n", avg_teams$TeamMean))

# 2. Team counts
cat("2. Team Counts by Institution\n")
cat("------------------------------------\n")
write.table(team_counts, row.names = FALSE, sep = "\t", quote = FALSE)
cat("\n")

# 3. Outstanding
cat("3. Institutions with Outstanding Winner Teams\n")
cat("------------------------------------\n")
write.table(outstanding, row.names = FALSE, col.names = FALSE, quote = FALSE)
cat("\n\n")

# 4. US Meritorious+
cat("4. US Institutions with Meritorious or Better\n")
cat("------------------------------------\n")
write.table(us_meritorious, row.names = FALSE, col.names = FALSE, quote = FALSE)

sink()
