options compress=yes; 
options YEARCUTOFF=1970;
libname lib ".";
proc contents data=lib.loan_data_2007_2014_train; run; 

/* 1. train model */
proc logistic data=lib.loan_data_2007_2014_train desc outmodel=pd_model; 
class /*char*/ grade (ref='G')
home_ownership (ref='RENT')
verification_status (ref='Verified')
initial_list_status (ref='f')
purpose (ref='ED_SB_WD_RE_MO_HO')
addr_state (ref='ND_NE_IA_NV_FL_HI_AL')
term (ref='60')
emp_length (ref='0')
/*num*/ F_MNTHS_ISSUE_D (ref='65-85')
f_int_rate (ref='20.281+')
f_annual_inc (ref='0-20K')
f_mths_since_last_delinq (ref='0-3')
f_dti (ref='22.4-35')
f_mths_since_last_record (ref='0-2')
f_mnths_earliest_cr_line (ref='0-140')
f_inq_last_6mths (ref='7+')
f_acc_now_delinq (ref='0') / param=reference;

model good_bad = 
/*char*/ grade home_ownership verification_status initial_list_status 
purpose addr_state term emp_length
/*num*/ F_MNTHS_ISSUE_D f_int_rate f_annual_inc f_mths_since_last_delinq
f_dti f_mths_since_last_record f_mnths_earliest_cr_line
f_inq_last_6mths f_acc_now_delinq ; run;

