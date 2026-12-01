NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510")

totals <- aggregate(Emissions ~ year, baltimore, sum)

png("plot2.png", width = 480, height = 480)

barplot(
  totals$Emissions,
  names.arg = totals$year,
  col = "orange",
  xlab = "Year",
  ylab = "PM2.5 Emissions",
  main = "Baltimore City PM2.5 Emissions"
)

dev.off()