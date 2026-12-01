library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

coal <- SCC[grep("coal", SCC$Short.Name, ignore.case = TRUE), ]

coalNEI <- NEI[NEI$SCC %in% coal$SCC, ]

totals <- aggregate(
  Emissions ~ year,
  coalNEI,
  sum
)

png("plot4.png", width = 480, height = 480)

print(
  ggplot(totals,
         aes(x = factor(year),
             y = Emissions)) +
    geom_bar(stat = "identity",
             fill = "darkgreen") +
    labs(
      title = "Coal Combustion PM2.5 Emissions in USA",
      x = "Year",
      y = "Emissions"
    )
)

dev.off()