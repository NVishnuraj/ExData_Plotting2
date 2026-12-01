library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

vehicle <- SCC[grep("vehicle", SCC$EI.Sector, ignore.case = TRUE), ]

motor <- NEI[NEI$SCC %in% vehicle$SCC &
               NEI$fips == "24510", ]

png("plot5.png", width = 480, height = 480)

print(
  ggplot(motor, aes(x=factor(year), y=Emissions)) +
    stat_summary(fun=sum, geom="bar", fill="steelblue") +
    xlab("Year") +
    ylab("PM2.5 Emissions") +
    ggtitle("Motor Vehicle Emissions in Baltimore")
)

dev.off()