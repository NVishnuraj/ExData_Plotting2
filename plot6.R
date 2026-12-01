library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

vehicle <- SCC[grep("vehicle", SCC$EI.Sector, ignore.case = TRUE), ]

motor <- NEI[
  NEI$SCC %in% vehicle$SCC &
    NEI$fips %in% c("24510","06037"),
]

motor$City <- ifelse(
  motor$fips=="24510",
  "Baltimore",
  "Los Angeles"
)

png("plot6.png", width = 480, height = 480)

print(
  ggplot(
    motor,
    aes(x=factor(year), y=Emissions)
  ) +
    stat_summary(fun=sum,
                 geom="bar",
                 fill="tomato") +
    facet_wrap(~City) +
    xlab("Year") +
    ylab("PM2.5 Emissions") +
    ggtitle("Motor Vehicle Emissions: Baltimore vs Los Angeles")
)

dev.off()