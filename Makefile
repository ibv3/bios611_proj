STELLARHOSTS_RAW = $(shell ls -t data/STELLARHOSTS*.csv | head -1)

all: report.md

clean: 
	rm -rf data/stellar_hosts.csv
	rm -rf figs/*
	rm -rf models/*

report.md: figs 

figs: figs/stellar_temps.png figs/spectral_types.png figs/rad_age_1.png \
figs/rad_age_2.png figs/rad_age_3.png figs/temp_met_1.png figs/temp_met_2.png \
figs/temp_met_3.png figs/feat_imp_1.png figs/feat_imp_2.png \
figs/num_plan_rad.png figs/num_plan_lum.png figs/num_plan.png figs/feat_imp_class_1.png

data/stellar_hosts.csv: $(STELLARHOSTS_RAW) code/process_stellar_hosts.R
	Rscript code/process_stellar_hosts.R $<

models/rf_model.rds: data/stellar_hosts.csv code/build_model.R
	Rscript code/build_model.R

figs/stellar_temps.png figs/spectral_types.png: data/stellar_hosts.csv code/stellar_temps.R
	Rscript code/stellar_temps.R
	
figs/rad_age_1.png figs/rad_age_2.png figs/rad_age_3.png: data/stellar_hosts.csv code/rad_age.R
	Rscript code/rad_age.R

figs/temp_met_1.png figs/temp_met_2.png figs/temp_met_3.png: data/stellar_hosts.csv code/temp_met.R
	Rscript code/temp_met.R

figs/feat_imp_1.png figs/feat_imp_2.png: models/rf_model.rds code/extract_features.R
	Rscript code/extract_features.R

figs/num_plan_rad.png figs/num_plan_lum.png: data/stellar_hosts.csv code/num_plan_facet.R
	Rscript code/num_plan_facet.R

figs/num_plan.png: data/stellar_hosts.csv code/num_plan.R
	Rscript code/num_plan.R

figs/feat_imp_class_1.png: data/stellar_hosts.csv code/build_model_2.R
	Rscript code/build_model_2.R

	

