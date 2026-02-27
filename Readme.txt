README


Data and Code for: Earnings-Based Borrowing Constraints and Macroeconomic Fluctuations
American Economic Journal: Macroeconomics
by Thomas Drechsel, University of Maryland (drechsel@umd.edu)
Prepared: April 2022, updated June/July 2022
openicpsr-167862


******************************************************************************************************************************


GENERAL OVERVIEW

The folder that contains this README.txt file also contains the following folders:
-- Section I
-- Section II
-- Section III
-- Section IV
These individual folders contain data and code to replicate all results in the body of the paper

This readme file first provides details about software requirements, data sources and access descriptions
Some descriptions refer to selected subfolders/files of the replication package which contain more details, e.g. about data construction

This readme file then turns to more detailed instructions to replicate the results
These instructions are organized section by section, as the different sections use distinct methods and data 


******************************************************************************************************************************


SOFTWARE AND DATA REQUIREMENTS


The results in the paper were produced using the following software:
-- Stata version 16.0
-- Matlab version R2017a
-- Dynare version 4.7.5 (freely available to download at https://www.dynare.org/download/)


The results in the paper were produced on a workstation with a 3.40 GHz CPU and 12 GB RAM
About 50 MB disk space are required for the data and code
With the above specifications: 
-- Most Figures and Tables can be reproduced within a few seconds
-- Some Figures and Tables can be reproduced within less than 15 minutes (e.g. Figure 5 (a))
-- The exception is the full Bayesian estimation (MCMC algorithm) in Section IV/Estimation codes
   This estimation algorithm takes about 10 hours to run with the above specifications


List of data sources and access statements:

The following data used in the paper are publicly available
-- Data from the US National Income and Product Accounts (NIPA)
   These data can be freely obtained through FRED: http://fred.stlouisfed.org
   ** The exact data codes (FRED ID's) are provided in Table A.7 of the Online Appendix to the paper **
   (A step-by-step description is also provided in Section III/SVAR/Data/Data_Construction_Details.xlsx)
   NIPA data are used in: 		Section I for deflating 
			  		Section III for the estimation of the SVAR, and for deflating in the local projections
			  		Section IV for the estimation of the DSGE model
-- Data from the US Financial Accounts (Flow of Funds)
   These data can be freely obtained through FRED: http://fred.stlouisfed.org
   ** The exact data codes (FRED ID's) are provided in Table A.7 of the Online Appendix to the paper **
   (A step-by-step description is also provided in Section III/SVAR/Data/Data_Construction_Details.xlsx)
   Financial Accounts data are used in: Section III for the estimation of the SVAR
			  		Section IV for the estimation of the DSGE model
-- Data from the BEA Fixed Asset Tables
   This data is freely available at https://apps.bea.gov/national/FA2004/Details/Index.htm 
   (see tables "Investment" and "Investment, fixed cost" in the category "Nonresidential Detailed Estimates")
   BEA Fixed Asset data are used in:	Section III for the local projections

The following data used in the paper cannot be made publicly available as they require a subscription with the provider
-- Dealscan
   Dealscan is owned by Thomason Reuters and requires a subscription; many universities and research institutions have such a subscription
   I retrieved this data through Wharton Research Data Services (WRDS), which requires a subscription: https://wrds-www.wharton.upenn.edu/
   This service and the data available thereon constitute valuable intellectual property and trade secrets of WRDS and/or its third-party suppliers
   Dealscan data are used in: 		Section I 
			  		Section III for the local projections
-- Compustat 
   Compustat is owned by S&P Global and requires a subscription; many universities and research institutions have such a subscription 
   More information is available at: https://www.marketplace.spglobal.com/en/datasets/compustat-fundamentals-(8)
   I retrieved this data through Wharton Research Data Services (WRDS), which requires a subscription: https://wrds-www.wharton.upenn.edu/
   This service and the data available thereon constitute valuable intellectual property and trade secrets of WRDS and/or its third-party suppliers
   Dealscan data are used in: 		Section III for the local projections

Note that the Dealscan, Compustat and BEA data are merged to one single firm panel data set in Section III
-- The merge between Dealscan and Compustat is enabled by Michael Roberts' identifier link
   This is available at: https://finance.wharton.upenn.edu/~mrrobert/styled-9/styled-12/index.html
-- The merge with the BEA data is enabled through a bridge between NAICS codes and BEA industry codes, provided by the BEA
While Dealscan and Compustat are not publicly available, I provide the merged data in the replication package, stripped down to minimum of required variables 
These variables incorporate the final transformations that needed to run the codes, so the data set does not contain 'original' Dealscan or Compustat variables
See Section III/Local projections/Local projections - data and do files/LP_data.dta


Statement about rights:
I certify that the author of the manuscript has legitimate access to and permission to use the data used in this manuscript


Controlled randomness:
Across the codes (wherever applicable) a fixed/deterministic seed is used for pseudorandom number generators 


******************************************************************************************************************************


SECTION BY SECTION INSTRUCTIONS TO REPLICATORS


Below I provide a description of the replication files for each section of the paper
This contains instructions to reproduce Figures and Tables in chronological order
Section and Table/Figure numbers correspond to the published version of the paper


Section I contains:
-- Data underlying Table 1 and Figure 1, provided in two Excel tables
-- Stata do files to create Table 1 and Figure 1: see folder "Do files"
   * These do files require access to the original Dealscan data tables (as described in the list of data sources above)
   * The Dealscan table and variable names are kept in line with the original tables
   * The do files have to be run in order: first "step1_covenants_append.do", then "step2_covenants_analyze.do"
   * The do files contain further comments; local directories need to be adjusted
   * The GDP deflator is used to compute real quantities (Source: FRED A191RD3A086NBEA) 
-- Matlab codes to plot Figure 1: see folder "Plotting"


Section II contains:
-- Matlab codes to solve the model and generate Figures 2 and 3 (installing Dynare is required)
   * This simply requires running the file "Run_sectionII.m" without any adjustments
   * The Dynare file that is called by "Run_sectionII.m" to solve the model is model_simple.mod
   * The code saves the figures as .eps files


Section III contains:
-- SVAR codes and data: see folder "SVAR"
   * Matlab code to produce Figure 5, Panel (a) 
   * The Matlab code also exports the estimated IST shock used in the local projections
   * In the subfolder "Data", I provide: 
    (1) One file with the final time series the way they enter the SVAR ("Data_SVAR.xlsx")
    (2) Step by step construction of the data, including Flow of Funds and FRED identifiers ("Data_Construction_Details.xlsx")
-- Local projection codes and data: see folder "Local projections"
   * I provide a .dta file as well as the relevant do files in "Local projections - data and do files"
   * The data set is the merged Compustat-Dealscan-BEA data (as described in the list of data sources above) 
   * The data set includes the IST shock from the SVAR and the equipment price sensitivity weights
   * The do files contain further comments; local directories need to be adjusted
   * The estimated coefficients from the do files are exported to Excel tables in "Local projections - estimated IRFs"
   * Matlab codes to plot Figure 5, Panels (b), (c), (d), as well as Figures 6 and 7: see folder "Plotting"
-- Industry-level investment price sensitivities: see folder "Industry-level equipment price sensitivities"
   * Data underlying Figure 4 in an excel file
   * Matlab codes to plot Figure 4: see folder "Plotting"
   * Various files for the constructing of this data (this is relevenat only for what is shown in the Online Appendix)
   * "Data3 - Weights for each Compustat firm" contains the final weights for each firm, which are also in the .dta file for the local projections 


Section IV contains:
-- Full Bayesian estimation results stored by Dynare, for both estimated versions of the model: see folder "Estimation results full"
   * This includes a log file as well as a mat file for each model version described in the paper (chi=0.2 and chi=0.8)
   * The results included in these log/mat files are used to produce the tables and figures shown in the paper
   * The folder also includes the relevant mod file, which helps to understand the result files (interpretation of variables, parameters, etc.)
-- Results production codes for Table 2, Figure 8, and Figure 9 in separate folders
   * The folders contain result data from the log/mat files in "Estimation results full" and matlab codes to plot the figures
   * In each case there is an excel file that describes how the results were retrieved from what Dynare stored 
-- Matlab/Dynare codes to a run the MCMC estimation from scratch: see "Estimation codes"
   * This is not required to re-create the tables/figures in the paper, but might be useful for other researchers to run variants of the model 
-- Note that some of the codes in this section are based on a model notation from a previous version of the paper
   * readme_BayesianEstimation.pdf provides a mapping, which should help replication

