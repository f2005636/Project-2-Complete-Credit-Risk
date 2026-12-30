options obs=100; /* cap input rows for the captured run */

/* sample raw loan files standing in for the Lending Club CSVs the script imports */
data _null_; infile datalines truncover; input; file 'loan_data_2007_2014.csv'; put _infile_;
datalines4;
id,loan_status,emp_length,term,earliest_cr_line,issue_d,addr_state,grade,home_ownership,initial_list_status,purpose,sub_grade,verification_status,total_rev_hi_lim,funded_amnt,annual_inc,acc_now_delinq,delinq_2yrs,inq_last_6mths,open_acc,pub_rec,total_acc,int_rate,dti,mths_since_last_delinq,mths_since_last_record,recoveries,total_rec_prncp
120120,Does not meet the credit policy. Status:Charged Off,5 years, 60 months,1997-11-01,2012-02-01,TX,C,OWN,w,vacation,C4,Verified,,8000,31713.26,0,4,0,19,5,30,6.89,8.84,,,119.99,4453.32
120121,Fully Paid,4 years, 36 months,1989-09-01,2012-10-01,PA,B,RENT,w,major_purchase,B2,Source Verified,,15000,72724.96,0,2,7,30,3,28,11.4,31.78,,,0,10484.92
120122,Fully Paid,1 year, 60 months,1994-09-01,2013-06-01,IL,B,OTHER,f,debt_consolidation,B1,Not Verified,,30000,133189.5,0,1,2,20,3,42,20.34,2.75,,16,0,2807.88
120123,Fully Paid,10+ years, 60 months,2006-02-01,2012-12-01,KS,C,OWN,w,house,C1,Verified,,15000,32460.93,0,2,3,30,3,10,8.99,16.07,58,50,0,4167.59
120124,Current,1 year, 36 months,2002-05-01,2014-07-01,OK,B,OWN,w,house,B5,Verified,,20000,15552.64,1,4,2,20,5,25,23.16,27.62,,,0,10309.83
120125,Charged Off,5 years, 36 months,2008-01-01,2013-11-01,VA,E,RENT,w,house,E2,Verified,,25000,22097.71,0,4,1,18,0,28,17.05,2.81,51,,4815.23,5198.82
120126,Fully Paid,6 years, 60 months,1993-06-01,2014-06-01,GA,D,RENT,w,credit_card,D3,Not Verified,,30000,126895.48,0,4,0,7,5,28,8.64,21.73,,63,0,811.27
120127,Fully Paid,9 years, 36 months,2005-02-01,2014-05-01,VA,E,OWN,f,moving,E2,Verified,,20000,63000.94,0,0,2,16,1,17,18.47,38.26,22,29,0,8944.55
120128,Does not meet the credit policy. Status:Charged Off,8 years, 36 months,1996-02-01,2012-02-01,ND,F,MORTGAGE,w,home_improvement,F1,Source Verified,,12000,116268.96,1,0,3,26,1,10,20.41,38.87,,,2316.74,4750.06
120129,Current,9 years, 36 months,1987-12-01,2012-03-01,ND,D,MORTGAGE,w,vacation,D5,Verified,,10000,,0,2,1,27,0,6,10.53,11.72,,76,0,2405.39
120130,Fully Paid,7 years, 36 months,2002-07-01,2012-01-01,NJ,E,ANY,w,house,E2,Not Verified,,20000,,0,2,7,24,0,40,7.11,27.29,59,,0,10614.53
120131,Current,7 years, 36 months,1988-09-01,2012-04-01,TX,D,OTHER,f,major_purchase,D5,Not Verified,,12000,108518.69,1,4,7,26,3,37,22.95,27.97,,13,0,10518.43
120132,Default,9 years, 36 months,1991-08-01,2012-07-01,AR,C,RENT,w,home_improvement,C3,Verified,,8000,35850.29,0,0,2,29,0,34,9.95,38.1,51,,0,3186.05
120133,Fully Paid,2 years, 60 months,2006-04-01,2012-12-01,WI,D,RENT,f,debt_consolidation,D3,Not Verified,,25000,109925.44,1,1,7,20,1,37,23.29,4.51,66,44,0,22963.7
120134,Does not meet the credit policy. Status:Charged Off,9 years, 60 months,1988-02-01,2013-05-01,WV,B,OWN,f,moving,B3,Verified,,5000,122944.32,0,2,0,9,0,45,7.59,10.42,24,17,1699.18,3040.89
120135,Fully Paid,< 1 year, 36 months,1988-08-01,2012-06-01,UT,B,RENT,w,small_business,B3,Not Verified,,25000,117532.26,0,2,7,22,0,22,12.25,0.73,,,0,6261.22
120136,Fully Paid,9 years, 60 months,2001-09-01,2012-09-01,PA,A,OTHER,f,moving,A2,Verified,,30000,127358.68,0,2,2,2,0,5,7.27,29.64,32,14,0,7667.82
120137,Fully Paid,1 year, 36 months,2006-07-01,2014-11-01,UT,B,OTHER,w,wedding,B3,Source Verified,,15000,88854.91,0,0,2,7,1,16,6.02,15.27,32,6,0,7119.65
120138,Charged Off,3 years, 60 months,1992-09-01,2012-02-01,OK,E,RENT,w,home_improvement,E5,Source Verified,,15000,112291.43,1,0,2,24,5,46,8.61,32.99,,,2363.87,10725.16
120139,Charged Off,4 years, 36 months,2008-12-01,2014-03-01,WV,E,OTHER,w,home_improvement,E1,Not Verified,,5000,48015.56,0,0,3,26,0,52,22.79,35.91,,,266.19,459.71
120140,Fully Paid,6 years, 60 months,2008-08-01,2013-02-01,TX,E,OTHER,f,debt_consolidation,E5,Not Verified,,15000,25458.7,0,1,2,21,1,44,16.22,0.5,,30,0,909.92
120141,Does not meet the credit policy. Status:Charged Off,< 1 year, 36 months,1988-12-01,2012-11-01,GA,C,RENT,f,debt_consolidation,C3,Source Verified,,30000,83393.5,0,2,1,30,0,9,16.47,5.67,38,60,5596.07,15721.97
120142,Fully Paid,10+ years, 36 months,2005-09-01,2013-02-01,CA,C,OTHER,f,medical,C3,Not Verified,,20000,61434.62,0,0,2,1,1,53,12.09,15.93,30,63,0,18797.62
120143,Charged Off,5 years, 60 months,2008-05-01,2013-06-01,NY,B,MORTGAGE,w,debt_consolidation,B3,Not Verified,,8000,48658.84,0,2,7,11,0,54,12.72,38.25,51,,1154.27,7074.13
120144,Current,9 years, 60 months,1997-09-01,2014-04-01,ND,G,RENT,w,car,G4,Source Verified,,8000,55199.2,0,2,1,10,3,40,18.04,4.79,7,,0,5145.64
120145,Fully Paid,7 years, 36 months,2010-08-01,2014-04-01,OK,A,RENT,w,other,A5,Verified,,30000,64721.22,0,0,3,13,3,52,15.44,15.07,43,,0,10146.09
120146,Fully Paid,5 years, 60 months,2003-06-01,2012-11-01,AR,A,MORTGAGE,w,car,A1,Source Verified,,12000,135919.03,1,4,3,1,0,30,22.74,37.13,12,32,0,6334.34
120147,Does not meet the credit policy. Status:Charged Off,10+ years, 36 months,1992-02-01,2012-03-01,IL,D,OWN,w,home_improvement,D3,Verified,,10000,86314.17,1,0,0,3,1,38,22.98,7.67,,90,340.01,2608.82
120148,Charged Off,10+ years, 60 months,1985-09-01,2013-08-01,GA,G,RENT,w,small_business,G4,Not Verified,,15000,25947.43,0,2,2,8,3,7,18.52,28.73,,,3282.01,5434.8
120149,Fully Paid,2 years, 36 months,2010-05-01,2014-09-01,RI,D,OWN,f,wedding,D1,Not Verified,,8000,40287.28,0,2,3,30,0,43,8.63,15.74,27,26,0,1703.59
;;;;
run;
data _null_; infile datalines truncover; input; file 'loan_data_2015.csv'; put _infile_;
datalines4;
id,loan_status,emp_length,term,earliest_cr_line,issue_d,addr_state,grade,home_ownership,initial_list_status,purpose,sub_grade,verification_status,total_rev_hi_lim,funded_amnt,annual_inc,acc_now_delinq,delinq_2yrs,inq_last_6mths,open_acc,pub_rec,total_acc,int_rate,dti,mths_since_last_delinq,mths_since_last_record,recoveries,total_rec_prncp
120150,Does not meet the credit policy. Status:Charged Off,5 years, 60 months,1997-11-01,2015-02-01,TX,C,OWN,w,vacation,C4,Verified,,8000,31713.26,0,4,0,19,5,30,6.89,8.84,,,119.99,4453.32
120151,Fully Paid,4 years, 36 months,1989-09-01,2015-10-01,PA,B,RENT,w,major_purchase,B2,Source Verified,,15000,72724.96,0,2,7,30,3,28,11.4,31.78,,,0,10484.92
120152,Fully Paid,1 year, 60 months,1994-09-01,2015-06-01,IL,B,OTHER,f,debt_consolidation,B1,Not Verified,,30000,133189.5,0,1,2,20,3,42,20.34,2.75,,16,0,2807.88
120153,Fully Paid,10+ years, 60 months,2006-02-01,2015-12-01,KS,C,OWN,w,house,C1,Verified,,15000,32460.93,0,2,3,30,3,10,8.99,16.07,58,50,0,4167.59
120154,Current,1 year, 36 months,2002-05-01,2015-06-01,OK,B,RENT,f,major_purchase,B2,Source Verified,,25000,34666.31,0,4,7,11,0,49,21.47,38.01,,,0,16374.16
120155,Fully Paid,10+ years, 36 months,2009-11-01,2015-07-01,TX,F,OWN,f,car,F1,Source Verified,,25000,28821.25,0,4,0,12,5,6,7.27,8.32,,62,0,9405.73
120156,Fully Paid,6 years, 60 months,1996-10-01,2015-08-01,TX,F,OWN,w,moving,F3,Not Verified,,8000,126895.48,0,4,0,7,5,28,8.64,21.73,15,60,0,216.34
120157,Fully Paid,9 years, 36 months,2005-02-01,2015-09-01,VA,E,OWN,f,moving,E2,Verified,,20000,63000.94,0,0,2,16,1,17,18.47,38.26,22,29,0,8944.55
120158,Does not meet the credit policy. Status:Charged Off,8 years, 36 months,1996-02-01,2015-02-01,ND,F,MORTGAGE,w,home_improvement,F1,Source Verified,,12000,116268.96,1,0,3,26,1,10,20.41,38.87,,,2316.74,4750.06
120159,Current,9 years, 36 months,1987-12-01,2015-03-01,ND,D,MORTGAGE,w,vacation,D5,Verified,,10000,,0,2,1,27,0,6,10.53,11.72,,76,0,2405.39
120160,Fully Paid,7 years, 36 months,2002-07-01,2015-01-01,NJ,E,ANY,w,house,E2,Not Verified,,20000,,0,2,7,24,0,40,7.11,27.29,59,,0,10614.53
120161,Current,7 years, 36 months,1988-09-01,2015-04-01,TX,D,OTHER,f,major_purchase,D5,Not Verified,,12000,108518.69,1,4,7,26,3,37,22.95,27.97,,13,0,10518.43
120162,Default,9 years, 36 months,1991-08-01,2015-07-01,AR,C,RENT,w,home_improvement,C3,Verified,,8000,35850.29,0,0,2,29,0,34,9.95,38.1,51,,0,3186.05
120163,Fully Paid,2 years, 60 months,2006-04-01,2015-12-01,WI,D,RENT,f,debt_consolidation,D3,Not Verified,,25000,109925.44,1,1,7,20,1,37,23.29,4.51,66,44,0,22963.7
120164,Does not meet the credit policy. Status:Charged Off,9 years, 60 months,1988-02-01,2015-05-01,WV,B,OWN,f,moving,B3,Verified,,5000,122944.32,0,2,0,9,0,45,7.59,10.42,24,17,1699.18,3040.89
120165,Fully Paid,< 1 year, 36 months,1988-08-01,2015-06-01,UT,B,RENT,w,small_business,B3,Not Verified,,25000,117532.26,0,2,7,22,0,22,12.25,0.73,,,0,6261.22
120166,Fully Paid,9 years, 60 months,2001-09-01,2015-09-01,PA,A,OTHER,f,moving,A2,Verified,,30000,127358.68,0,2,2,2,0,5,7.27,29.64,32,14,0,7667.82
120167,Fully Paid,1 year, 60 months,2006-07-01,2015-10-01,RI,B,RENT,f,other,B3,Not Verified,,12000,19650.31,0,0,2,6,0,26,12.87,18.99,,,0,6033.17
120168,Fully Paid,5 years, 36 months,2009-01-01,2015-05-01,GA,B,MORTGAGE,w,credit_card,B5,Not Verified,,8000,35959.04,1,1,3,5,1,51,17.14,5.79,19,,0,6598.86
120169,Default,1 year, 60 months,2005-07-01,2015-09-01,FL,F,OTHER,f,vacation,F1,Not Verified,,5000,,1,1,0,15,0,52,22.79,35.91,,,0,459.71
120170,Fully Paid,6 years, 60 months,2008-08-01,2015-02-01,TX,E,OTHER,f,debt_consolidation,E5,Not Verified,,15000,25458.7,0,1,2,21,1,44,16.22,0.5,,30,0,909.92
120171,Does not meet the credit policy. Status:Charged Off,< 1 year, 36 months,1988-12-01,2015-11-01,GA,C,RENT,f,debt_consolidation,C3,Source Verified,,30000,83393.5,0,2,1,30,0,9,16.47,5.67,38,60,5596.07,15721.97
120172,Fully Paid,10+ years, 36 months,2005-09-01,2015-02-01,CA,C,OTHER,f,medical,C3,Not Verified,,20000,61434.62,0,0,2,1,1,53,12.09,15.93,30,63,0,18797.62
120173,Charged Off,5 years, 60 months,2008-05-01,2015-06-01,NY,B,MORTGAGE,w,debt_consolidation,B3,Not Verified,,8000,48658.84,0,2,7,11,0,54,12.72,38.25,51,,1154.27,7074.13
120174,Current,9 years, 60 months,1997-09-01,2015-12-01,ND,G,RENT,w,car,G4,Source Verified,,8000,55199.2,0,2,1,10,3,40,18.04,4.79,7,,0,5145.64
120175,Fully Paid,2 years, 36 months,2010-08-01,2015-08-01,NM,A,MORTGAGE,w,other,A2,Source Verified,,20000,91898.4,0,2,3,14,5,18,12.78,13.53,58,,0,1241.19
120176,Charged Off,3 years, 36 months,1996-03-01,2015-02-01,IL,C,RENT,f,moving,C4,Not Verified,,15000,24873.61,1,2,1,26,0,19,8.78,20.89,32,52,2591.02,10231.13
120177,Charged Off,3 years, 36 months,2005-08-01,2015-09-01,UT,G,ANY,f,moving,G1,Verified,,5000,,1,1,1,26,5,5,6.19,12.06,,,1291.01,2303.45
120178,Charged Off,2 years, 60 months,1992-08-01,2015-09-01,AR,C,RENT,f,small_business,C4,Source Verified,,12000,19603.15,0,2,2,22,3,17,6.12,11.68,4,84,265.48,10141.8
120179,Fully Paid,8 years, 60 months,1991-05-01,2015-04-01,NM,A,OWN,f,medical,A1,Not Verified,,30000,68117.1,0,0,7,5,3,8,18.78,7.36,29,,0,13489.26
;;;;
run;
