# SeCoS: Semantic Conceptual Structure — code and data

Code and derived data for the article *Mapping sports injury research using bibliometric and embedding-based analysis* (G. Zammarchi and C. Pisanu, *Computational Statistics*).

## Using SeCoS on other data

```r
source("R/secos.R")
library(bibliometrix)
M <- convert2df("savedrecs.txt", dbsource = "wos", format = "plaintext")
reticulate::use\\\_condaenv("my-env")          # Python with torch and transformers
x <- secos(M, field = "DE", min\\\_docs = 50, remove\\\_terms = c("sport", "injury"))
plot(x, labels = 25)
head(x$map)                                  # coordinates, ellipses, stability, uncertain positions
```

From a matrix of embeddings computed elsewhere, `secos\\\_map()` gives the consensus map directly, for instance `secos\\\_map(as.matrix(read.csv("results/embeddings\\\_sbert.csv", row.names = 1)))`, which reproduces `results/consensus\\\_map.csv`.

## License

The code (`R/` and `scripts/`) is released under the MIT License (`LICENSE`). The data files in `data/` and `results/` are released under the Creative Commons Attribution 4.0 International License (CC BY 4.0, https://creativecommons.org/licenses/by/4.0/). Neither license applies to the Web of Science records, which are not distributed.

