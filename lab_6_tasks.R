library(tidyverse)

grades = tibble(
  student = 1:10,
  class_A = c(45, 52, 58, 63, 68, 72, 75, 80, 88, 95),
  class_B = c(78, 80, 82, 84, 85, 86, 88, 90, 92, 95),
  class_C = c(55, 62, 70, 78, 85, 90, 94, 97, 99, 100),
  class_D = c(30, 35, 40, 44, 48, 50, 53, 56, 60, 64)
)

# 1
grades_long = grades %>%
  pivot_longer(cols = starts_with("class_"),
               names_to = "class",
               values_to = "score",
               names_prefix = "class_")

head(grades_long, 10)
nrow(grades_long)

# 2
summary_stats = grades_long %>%
  group_by(class) %>%
  summarise(
    mean = round(mean(score), 2),
    variance = round(var(score), 2),
    sd = round(sd(score), 2),
    cv = round(sd(score) / mean(score) * 100, 2)
  )

summary_stats

# 3
ranking_sd = summary_stats %>%
  arrange(sd)
ranking_sd

ranking_cv = summary_stats %>%
  arrange(cv)
ranking_cv 

# 4
ggplot(grades_long, aes(x = class, y = score, fill = class)) +
  geom_boxplot(alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.15, size = 2) +
  labs(title = "Exam Scores by Class", x = "Class", y = "Score") +
  theme_minimal()

ggplot(summary_stats, aes(x = class, y = sd, fill = class)) +
  geom_col() +
  geom_text(aes(label = sd), vjust = -0.5) +
  labs(title = "Standard Deviation by Class", x = "Class", y = "SD") +
  theme_minimal()

ggplot(summary_stats, aes(x = class, y = cv, fill = class)) +
  geom_col() +
  geom_text(aes(label = cv), vjust = -0.5) +
  labs(title = "Coefficient of Variation by Class", x = "Class", y = "CV (%)") +
  theme_minimal()

grades_pct = grades_long %>%
  group_by(class) %>%
  mutate(pct_of_mean = score / mean(score) * 100) %>%
  ungroup()

ggplot(grades_pct, aes(x = class, y = pct_of_mean, fill = class)) +
  geom_boxplot(alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.15, size = 2) +
  geom_hline(yintercept = 100, linetype = "dashed") +
  labs(title = "Scores as % of Class Mean", x = "Class", y = "% of Class Mean") +
  theme_minimal()

  # 5
  
  # 1. The most consistent classroom is Class B, which has the lowest SD (5.35) and the lowest CV (6.23%).
  #    The least consistent classroom is Class D, which has the highest CV (22.67%).
  #    Using SD alone, Class C would look the least consistent (16.10), but SD does not account for differences in class averages.
  
  # 2. Class C and Class D are such a pair.
  #    Class C has the larger SD (16.10 vs 10.88) but the smaller CV (19.40% vs 22.67%).
  #    SD measures spread in raw points and ignores how big the scores are.
  #    Class D has a low average of 48, so a spread of about 11 points is almost a quarter of a typical score.
  #    Class C has a high average of 83, so a spread of about 16 points is less than a fifth of a typical score.
  #    Relative to its own average, Class D is more spread out, so SD alone made Class D look more consistent than it really is.
  
  # 3. Class A (CV = 22.58%) and Class D (CV = 22.67%) have almost the same CV, a difference of only 0.09 percentage points.
  #    This means both classes are equally consistent relative to their own averages.
  #    With only 10 students per class, such a small difference is not meaningful.
  #    One student scoring a few points differently could reverse the order, so the two classes should be treated as tied.
  
  # 4. Class B is the most consistent class (CV = 6.23%).
  #    Class B also has the highest average (mean = 86).
  #    So in this data they are the same class, but that is a coincidence and not a rule.
  #    Class D shows that consistency is not the same as good performance.
  #    Its SD (10.88) is the second lowest, but it has the lowest average (48), so its students are close together at a low level.
  
  # 5. CV is more useful than SD when comparing the price volatility of two investments.
  #    Stock X averages $1000 with an SD of $50, while Stock Y averages $20 with an SD of $5.
  #    By SD, Stock X looks ten times more volatile.
  #    By CV, Stock X is 5% and Stock Y is 25%, so Stock Y is actually five times riskier relative to its price.
  #    Investors care about percentage gains and losses, so CV gives the fairer comparison.
