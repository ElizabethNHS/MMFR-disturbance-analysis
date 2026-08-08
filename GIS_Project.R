library(tidyverse)

CT <- read.csv("stations_CT_final_v2.csv")
vDNA <- read.csv("stations_vDNA_final.csv")
iDNA <- read.csv("stations_iDNA_final.csv")

#quick check
glimpse(CT)

#Pearsons correlation HA_RAI vs road distance CT
cor.test(CT$HA_RAI, CT$distance, method = "pearson")

#Pearson correlation HA_RAI vs gHM CT
cor.test(CT$HA_RAI, CT$gHM, method ="pearson")

#t-test : road distance (or HM) vs protective/productive
all_stations <- bind_rows(CT, vDNA, iDNA)
all_stations$reserve_type <- ifelse(all_stations$site %in% c("VJR", "NEC"), "protected", "managed")
t.test(distance ~ reserve_type, data = all_stations)

#Anova to look at site-level comparison
anova_model <- aov(distance ~ site, data = all_stations)
summary(anova_model)

#post hoc test to see which specific site pairs differ
TukeyHSD(anova_model)

all_stations %>%
  group_by(site) %>%
  summarise(mean_distance = mean(distance, na.rm = TRUE),
            sd_distance = sd(distance, na.rm = TRUE),
            n = n())

#checking anova assumptions
shapiro.test(residuals(anova_model))

#came back significant = non-normal residuals = LIMITATION
#due to small sample size, so do non-parametric test
#Kruskal-Wallis
kruskal.test(distance ~ site, data = all_stations)
