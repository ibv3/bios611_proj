# NASA Exoplanet Stellar Host Data

## Introduction

NASA Exoplanet Stellar Host Data (hosted at <https://exoplanetarchive.ipac.caltech.edu/cgi-bin/TblView/nph-tblView?app=ExoTbls&config=STELLARHOSTS>) records data on stellar objects in systems that have planets. In this project, I explore the distribution of star data itself, and analyze if features of stars are associated with number of orbiting planets.

## 1. Distribution of Stellar Temperatures

What is the distribution of temperatures among stars that host exoplanets?

![Distribution of Stellar temperatures (in K).](figs/stellar_temps.png)

Temperatures cluster around a mean of 5297 K (SD = 1140 K). This is typical of stars in the G spectral class.

![Distribution of star spectral types using Morgan-Keenan system.](figs/spectral_types.png)

Of the spectral type data that is available, G is the most common spectral type of stars observed that host exoplanets. This seems to agree with the temperature plot from earlier.

Overall, these observations may be due to the fact that stars and systems close to that of the Sun and the Solar System are better studied. In addition, it may be more difficult to identify planets near stars of higher temperatures, which may exclude higher temperature stars from this dataset.

## 2. Stellar Mass and Stellar Radius

Is there a relationship between the mass and radius of stars that host exoplanets? Furthermore, do older stars exhibit differences from younger stars?

![Stellar mass (in solar masses) vs stellar radius (in solar radii), log-log scale, by age of star in gigayears.](figs/rad_age_1.png)

Visually, there does seem to be a relationship between star mass and radius on the log log scale: as star mass increases, star radius seems to increase. However, this relationship does not seem to be directly linear. In addition, I see that older stars with lower masses may have larger radii compared to their younger counterparts.

To see this, I fit 3 regressions:

- log(stellar_radius) \~ log(stellar_mass)

- log(stellar_radius) \~ log(stellar_mass) + stellar_mass

- log(stellar_radius) \~ log(stellar_mass) + stellar_mass \* age

### Results

![Linear vs Nonlinear regression of stellar radius vs stellar mass (log-log).](figs/rad_age_2.png)

Unsurprisingly, the nonlinear regression seems to better fit the data than the linear regression.

![Nonlinear regressions of stellar radius vs stellar mass by age. (Green: nonlinear regression not accounting for age).](figs/rad_age_3.png)

The regression with interactions seems to confirm that among star systems with planets, older stars have larger radii for the same masses. This seems to make sense because most stars tend to increase in size as they age, with exceptions of massive or very small stars, which are less likely (as in part 1) to have planets observed and thus less likely to become noted in this dataset.

## 3. Stellar Metallicity and Stellar Temperature

In general, higher stellar metallicity corresponds to lower surface temperature, because heavy elements absorb more photons. Is this observed here?

![Stellar metallicity (Fe/H) vs stellar temperature.](figs/temp_met_1.png)

There doesn't seem to be a clear relationship, but I see banding in the metallicy data. This is likely due to rounding of metallicy to 3 decimal places.

![Distribution of stellar metallicity (Fe/H).](figs/temp_met_2.png)

Inspecting metallicy further, I see that banding periodically thickens and thins. This may point to different rounding conventions from different sources. It should also be noted that this banding appears despite the condensing of data into one measurement per star.

To determine the relationship between mellaticity and temperature, I conduct the simple regression stellar_temp \~ stellar_metallicity.

![Linear regression for stellar temperature vs metallicity.](figs/temp_met_3.png)

The linear regression shows a statistically significant positive relationship between stellar metallicity and log temperature (beta = 179.65, p = 0.00255). This suggests that stars with higher metallicities tend to have slightly higher temperatures. However, the relationship is very weak, with an R squared value of 0.002119, meaning that metallicity explains only approximately 0.21% of the variation in stellar temperature. Therefore, although the relationship is statistically significant, metallicity alone is not a meaningful predictor of stellar temperature.

## 
