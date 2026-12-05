data1 <- data.frame(ID = 1:2,                      # Create first example data frame
                    X1 = c("a1", "a2"),
                    stringsAsFactors = FALSE)
data2 <- data.frame(ID = 2:3,                      # Create second example data frame
                    X2 = c("b1", "b2"),
                    stringsAsFactors = FALSE)


install.packages("dplyr")                          # Install dplyr package
library("dplyr")                                   # Load dplyr package

data_innerJoin = inner_join(data1, data2, by = "ID")                # Apply inner_join dplyr function
data_innerJoin

data_leftJoin = left_join(data1, data2, by = "ID")                 # Apply left_join dplyr function
data_fullJoin = full_join(data1, data2, by = "ID")                 # Apply full_join dplyr function



