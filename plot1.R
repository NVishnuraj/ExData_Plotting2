NEI <- readRDS("summarySCC_PM25.rds")

totals <- aggregate(Emissions ~ year, NEI, sum)

png("plot1.png", width=480, height=480)

barplot(
  totals$Emissions,
  names.arg=totals$year,
  col="steelblue",
  xlab="Year",
  ylab="Total PM2.5 Emissions",
  main="Total PM2.5 Emissions in USA"
)

dev.off()