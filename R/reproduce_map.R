source("R/secos.R")
terms <- read.csv("data/terms.csv", stringsAsFactors = FALSE)$term
E <- as.matrix(read.csv("data/embeddings_sbert.csv", row.names = 1, check.names = FALSE))[terms, ]
x <- secos_map(E, n_neighbors = 10, min_dist = 0.1, replicates = 100L, seeds = 1:100)
print(x)
paper <- read.csv("results/consensus_map.csv", stringsAsFactors = FALSE)
paper <- paper[match(x$map$term, paper$term), ]
cat("Maximum difference from the map of the paper:",
    max(abs(c(x$map$x - paper$x, x$map$y - paper$y, x$map$stability - paper$stability))), "\n")
dir.create("results", showWarnings = FALSE)
write.csv(x$map, "results/consensus_map_reproduced.csv", row.names = FALSE)
writeLines(capture.output(sessionInfo()), "results/sessionInfo.txt")
