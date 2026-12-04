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

## 4.1 Stellar Feature Regression

To investigate what stellar features are most predictive of the number of planets, I trained a Random Forest Regression on all of the available stellar features with a 8:2 train:test split.

![Distirbution of number of planets.](figs/num_plan.png)

Systems have 1-8 orbiting planets, with the bulk of data having 1 planet. Because of this, I do not expect the model to perform very well.

```         
Call:
 randomForest(x = train[, features], y = train$sy_pnum, ntree = 1000,      importance = TRUE) 
               Type of random forest: regression
                     Number of trees: 1000
No. of variables tried at each split: 3

          Mean of squared residuals: 0.5614713
                    % Var explained: 1.88
```

The training resulted in MSE of 0.56 and explained 1.88% of the variance in the number of planets, indicating that stellar features may not be effective predictors of the number of planets in a system.

```         
Test results
RMSE: 0.7711717 
MAE: 0.4926223 
R-squared: 0.03300869 
```

The model performed relatively poorly in predicting the number of planets based on stellar features on the test data. This may be due to choosing a regression model on ordinal data, where most of the data is only in 2 bins.

![Feature importance rankings of Random Forest Regression.](figs/feat_imp_1.png)

The most predictive feature extracted from the model was stellar radius, with the second highly predictive feature being luminance. This may be because these features are closely related via Stefan Boltzmann Law. In fact, the top 5 features all seem to be related to star size.

![Correlation matrix for top predictive features of number of planets.](figs/feat_imp_2.png)

We see that the top 5 features are more correlated with each other.

![Stellar radii grouped by number of planets in system.](figs/num_plan_rad.png)

Stellar radii seems to on average be similar for all planet counts. However, we can see some visual differences on the shapes of the violin plots: as number of planets increases, we see less outliers. This could be due to relatively small sample sizes of higher planet counts.

```         
> cor.test(stellar_hosts$st_rad, stellar_hosts$sy_pnum,
+          method = "spearman",
+          exact = FALSE)

    Spearman's rank correlation rho

data:  stellar_hosts$st_rad and stellar_hosts$sy_pnum
S = 1.9665e+10, p-value = 2.221e-09
alternative hypothesis: true rho is not equal to 0
sample estimates:
        rho 
-0.08644774 
```

Performing a Spearman correlation test reveals that there is no significant relationship between stellar radius and number of planets in a system.

## 4.2 Stellar Feature Classification

Because of the class imbalance observed earlier, I decided to try running a Random Forest Classifier to classify stars to either belonging in systems with 1 planet or more than 1 planet.

```         
Call:
 randomForest(x = train[, features], y = train$planet_class, ntree = 1000,      importance = TRUE) 
               Type of random forest: classification
                     Number of trees: 1000
No. of variables tried at each split: 3

        OOB estimate of  error rate: 22.99%
Confusion matrix:
      1 2+ class.error
1  3232 99   0.0297208
2+  882 55   0.9413020
```

The random forest model achieves an OOB error rate of 22.99%, suggesting an overall classification accuracy of approximately 77.01%. However, performance differs substantially between the two classes. The model has a low classification error on single planet systems at 2.97%, but has a high classification error for multiple planet systems at 94.13%. This indicates that despite its relatively low overall error rate, the model is not effective at distinguishing between the two classes, particularly for multi-planet systems.

```         
      Predicted
Actual   1  2+
    1  819  11
    2+ 216  21

Accuracy: 0.787254 
Precision: 0.65625 
Recall: 0.08860759 
Specificity: 0.986747 
F1-score: 0.1561338 
```

The model performs similarly on the test data to the training data, in that it predicts single planet systems with relatively high accuracy, but performs poorly on detecting multiple planet systems.

![Feature importance rankings of Random Forest Classification.](figs/feat_imp_class_1.png)

Here we find that stellar luminescence is the best predictor of single vs multi planet systems.

![Stellar radii grouped by number of planets in system.](figs/num_plan_lum.png)

Similar to the previous plot, we see that the median luminescence seems about the same across single or multi planet systems.
