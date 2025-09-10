library(dplyr)
library(ggplot2)
library(readr)
library(lubridate)

df <- readr::read_csv("data/geom_col_data.csv",
               col_select = c("dtime", "var"))

basic_col <- ggplot(df, aes(x = dtime, y = var)) +
  geom_col() +
  labs(
    title = "geom_col Plot with Inaccurate Column Heights"
  )
basic_col