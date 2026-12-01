library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510")

totals <- aggregate(
  Emissions ~ year + type,
  baltimore,
  sum
)

png("plot3.png", width = 480, height = 480)

print(
  ggplot(totals,
         aes(x = factor(year),
             y = Emissions,
             fill = type)) +
    geom_bar(stat = "identity") +
    facet_wrap(~type) +
    labs(
      title = "PM2.5 Emissions by Source Type in Baltimore",
      x = "Year",
      y = "Total Emissions"
    )
)

dev.off()