# Load the dataset
df <- read_csv("Netflix_shows_movies.csv")

# Count ratings
rating_counts <- df %>%
  count(rating, sort = TRUE)

# Create bar chart
ggplot(rating_counts, aes(x = reorder(rating, -n), y = n)) +
  geom_bar(stat="identity", fill="steelblue") +
  labs(
    title = "Netflix Ratings Distribution",
    x = "Rating",
    y = "Number of Titles"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))