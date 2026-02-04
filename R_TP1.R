View(iris)

nrow(iris)

ncol(iris)

colnames(iris)

summary(iris)


iris[, c("Sepal.Length","Species")]

iris[c(100,103,105),]

iris[c(50:100),]

mean(iris[,c("Sepal.Length")])

median(iris[,c("Sepal.Width")])

sd(iris[,c("Petal.Length")])

quantile(iris[,c("Petal.Width")], probs = seq(from = 0.1, to = 0.9, by = 1))

dfManga <- read.csv("C:/Users/emartinez/Downloads/manga.csv", header = TRUE, sep = ",", dec = ".")
dfAnime <- read.csv("C:/Users/emartinez/Downloads/anime.csv", header = TRUE, sep = ",", dec = ".")
class(dfManga)
class(dfAnime)


dim(dfAnime)
dim(dfManga)



mean(dfAnime[,c("Score")])
mean(dfManga[,c("Score")])


sum(dfAnime[,c("Vote")])
sum(dfManga[,c("Vote")])

sd(dfAnime[,c("Score")])
sd(dfManga[,c("Score")])

quantile(dfAnime[,c("Score")], probs = seq(from = 0.1, to = 0.9, by = 1))
quantile(dfManga[,c("Score")], probs = seq(from = 0.1, to = 0.9, by = 1))


extraction1 <- subset(dfManga, Score > 9)
nrow(extraction1)

extraction2 <- subset(dfManga, Vote >= 200000)
nrow(extraction2)

extraction3 <- subset(dfManga, Vote > 200000 & Score > 8)
nrow(extraction3)

extraction4 <- subset(dfManga, Score >= 7 & Score <= 8)
nrow(extraction4)

effectifRating <- table(dfAnime$Rating)
print(effectifRating)
length(effectifRating)
prop.table(effectifRating)

extraction2 <- subset(dfAnime, Rating == "R - 17+ (violence & profanity)")
nrow(extraction2)

extraction3 <- subset(dfAnime, Rating == "R - 17+ (violence & profanity)" & Score > 8)
nrow(extraction2)

extraction4 <- subset(dfAnime, Rating != "R - 17+ (violence & profanity)")
nrow(extraction4)

extraction5 <- subset(dfAnime, Rating %in% c("PG - Children","G - All Ages"))
nrow(extraction5)




