options obs=100; /* cap input rows for the captured run */

/* sample of the split loan tables the earlier steps leave in the lib folder */
libname lib ".";

data lib.loan_data_2007_2014_train;
  infile datalines dsd truncover;
  length id 8 loan_status $40 funded_amnt 8 mths_since_last_delinq 8 mths_since_last_record 8 recoveries 8 total_rec_prncp 8;
  input id loan_status funded_amnt mths_since_last_delinq mths_since_last_record recoveries total_rec_prncp;
datalines4;
120120,Does not meet the credit policy. Status:Charged Off,8000,,,119.99,4453.32
120125,Charged Off,25000,51,,4815.23,5198.82
120128,Does not meet the credit policy. Status:Charged Off,12000,,,2316.74,4750.06
120132,Default,8000,51,,0,3186.05
120138,Charged Off,15000,,,2363.87,10725.16
120139,Charged Off,5000,,,266.19,459.71
120141,Does not meet the credit policy. Status:Charged Off,30000,38,60,5596.07,15721.97
120143,Charged Off,8000,51,,1154.27,7074.13
120148,Charged Off,15000,,,3282.01,5434.8
120151,Charged Off,15000,,7,1174.29,2924.12
120152,Default,5000,34,36,0,3460.55
120153,Charged Off,8000,,,791.38,1063.45
120159,Charged Off,12000,,,200.22,3674.57
120161,Charged Off,8000,7,,82.74,7240.5
120164,Charged Off,10000,,,89.16,2435.88
120167,Default,25000,67,,0,16630.91
120177,Does not meet the credit policy. Status:Charged Off,10000,,,3258.56,2812.12
120178,Charged Off,8000,,39,182.6,6210.44
120182,Charged Off,25000,,52,1085.01,4532.45
120184,Does not meet the credit policy. Status:Charged Off,8000,,,1366.4,4459.91
120194,Does not meet the credit policy. Status:Charged Off,25000,,,9786.31,19261.14
120196,Charged Off,5000,21,,712.31,1217.69
120199,Does not meet the credit policy. Status:Charged Off,5000,,,138.53,3141.25
120200,Default,5000,,6,0,1370.56
120214,Charged Off,10000,,,1522.97,6960.04
120215,Charged Off,8000,54,,899.73,6226.01
120217,Default,10000,31,,0,4480.18
120122,Fully Paid,30000,,16,0,2807.88
120123,Fully Paid,15000,58,50,0,4167.59
120124,Current,20000,,,0,10309.83
120126,Fully Paid,30000,,63,0,811.27
120129,Current,10000,,76,0,2405.39
120130,Fully Paid,20000,59,,0,10614.53
120131,Current,12000,,13,0,10518.43
120133,Fully Paid,25000,66,44,0,22963.7
120136,Fully Paid,30000,32,14,0,7667.82
120137,Fully Paid,15000,32,6,0,7119.65
120140,Fully Paid,15000,,30,0,909.92
120142,Fully Paid,20000,30,63,0,18797.62
120145,Fully Paid,30000,43,,0,10146.09
120146,Fully Paid,12000,12,32,0,6334.34
120149,Fully Paid,8000,27,26,0,1703.59
120150,Fully Paid,25000,58,,0,23887.87
120156,Fully Paid,12000,2,53,0,3399.61
120157,Fully Paid,20000,54,3,0,12813.33
120158,Fully Paid,10000,19,,0,8245.56
120160,Fully Paid,20000,58,,0,13141.92
120163,Fully Paid,20000,34,,0,2987.3
120165,Fully Paid,15000,52,,0,2958.87
120166,Fully Paid,25000,23,9,0,22281.85
120168,Fully Paid,25000,30,28,0,1695.69
120170,Current,15000,4,4,0,809.47
120171,Fully Paid,20000,66,,0,8442.6
120172,Fully Paid,10000,,,0,6427.01
120173,Fully Paid,10000,,42,0,1092.79
120176,Current,30000,,,0,15812.29
120179,Current,8000,,,0,4316.34
120180,Current,30000,38,48,0,21545.52
120181,Fully Paid,30000,,37,0,21395.43
120185,Fully Paid,5000,,,0,4009.24
120186,Fully Paid,20000,38,8,0,11732.86
120187,Current,10000,36,,0,5361.52
120188,Current,15000,67,,0,6951.51
120191,Fully Paid,30000,,19,0,20329.28
120192,Fully Paid,8000,,,0,1195.14
120193,Fully Paid,15000,,34,0,5464.2
120195,Fully Paid,30000,,,0,14298.43
120198,Fully Paid,12000,19,,0,3898.56
120201,Fully Paid,12000,,71,0,6679.84
120202,Fully Paid,10000,9,,0,8389.66
120203,Current,10000,,1,0,5954.2
120205,Current,25000,50,,0,14685.07
120206,Fully Paid,20000,10,,0,12626.37
120207,Fully Paid,5000,39,,0,2547.44
120208,Fully Paid,25000,,88,0,9899.83
120211,Fully Paid,30000,,21,0,12124.52
120212,Fully Paid,8000,70,,0,1542.59
120213,Fully Paid,25000,37,52,0,15222.92
120216,Current,10000,,,0,6915.25
;;;;
run;

data lib.loan_data_2007_2014_test;
  infile datalines dsd truncover;
  length id 8 loan_status $40 funded_amnt 8 mths_since_last_delinq 8 mths_since_last_record 8 recoveries 8 total_rec_prncp 8;
  input id loan_status funded_amnt mths_since_last_delinq mths_since_last_record recoveries total_rec_prncp;
datalines4;
120134,Does not meet the credit policy. Status:Charged Off,5000,24,17,1699.18,3040.89
120147,Does not meet the credit policy. Status:Charged Off,10000,,90,340.01,2608.82
120154,Charged Off,8000,38,36,1193.51,6467.54
120175,Charged Off,10000,33,62,78.63,5121.91
120190,Charged Off,25000,,33,5644.76,20930.45
120209,Does not meet the credit policy. Status:Charged Off,12000,,,1511.01,2081.61
120121,Fully Paid,15000,,,0,10484.92
120127,Fully Paid,20000,22,29,0,8944.55
120135,Fully Paid,25000,,,0,6261.22
120144,Current,8000,7,,0,5145.64
120155,Fully Paid,12000,58,6,0,4424.5
120162,Fully Paid,15000,,41,0,10330.93
120169,Fully Paid,8000,,,0,2260.75
120174,Fully Paid,25000,,65,0,10813.22
120183,Fully Paid,10000,40,,0,5938.63
120189,Fully Paid,5000,,27,0,2786.9
120197,Fully Paid,15000,,,0,1650.6
120204,Fully Paid,30000,,69,0,14920.12
120210,Fully Paid,20000,15,69,0,4835.99
120218,Fully Paid,15000,,,0,10959.63
;;;;
run;

data lib.loan_data_2015_train;
  infile datalines dsd truncover;
  length id 8 loan_status $40 funded_amnt 8 mths_since_last_delinq 8 mths_since_last_record 8 recoveries 8 total_rec_prncp 8;
  input id loan_status funded_amnt mths_since_last_delinq mths_since_last_record recoveries total_rec_prncp;
datalines4;
120150,Does not meet the credit policy. Status:Charged Off,8000,,,119.99,4453.32
120158,Does not meet the credit policy. Status:Charged Off,12000,,,2316.74,4750.06
120162,Default,8000,51,,0,3186.05
120164,Does not meet the credit policy. Status:Charged Off,5000,24,17,1699.18,3040.89
120171,Does not meet the credit policy. Status:Charged Off,30000,38,60,5596.07,15721.97
120173,Charged Off,8000,51,,1154.27,7074.13
120176,Charged Off,15000,32,52,2591.02,10231.13
120177,Charged Off,5000,,,1291.01,2303.45
120180,Late (31-120 days),20000,,84,0,16440.16
120182,Charged Off,8000,,14,2289.83,632.12
120185,Does not meet the credit policy. Status:Charged Off,30000,,,1430.6,4241.08
120186,Does not meet the credit policy. Status:Charged Off,20000,53,24,623.48,8356.91
120189,Charged Off,12000,6,,1841.17,7906.11
120191,Charged Off,8000,,63,3061.25,1899.19
120193,Charged Off,20000,,,2327.77,4485.18
120197,Default,15000,,21,0,5873.45
120205,Charged Off,25000,,5,5433.6,17109.01
120208,Default,8000,,68,0,1343.3
120209,Charged Off,30000,,,6660.77,25223.03
120210,Charged Off,20000,55,,1444.15,13180.47
120216,Does not meet the credit policy. Status:Charged Off,15000,8,,4987.73,12239.79
120220,Charged Off,20000,,86,1461.36,115.55
120221,Charged Off,8000,61,48,1248.15,7109.66
120226,Charged Off,30000,,16,8575.08,7513.74
120229,Charged Off,10000,9,,2019.1,2366.52
120231,Charged Off,30000,61,,4004,10439.85
120233,Does not meet the credit policy. Status:Charged Off,8000,49,89,921.8,4603.46
120236,Charged Off,12000,,,1695.28,6804.32
120241,Does not meet the credit policy. Status:Charged Off,12000,30,,4522.02,7890.26
120245,Does not meet the credit policy. Status:Charged Off,30000,,,5140.2,6042.33
120152,Fully Paid,30000,,16,0,2807.88
120153,Fully Paid,15000,58,50,0,4167.59
120154,Current,25000,,,0,16374.16
120155,Fully Paid,25000,,62,0,9405.73
120157,Fully Paid,20000,22,29,0,8944.55
120159,Current,10000,,76,0,2405.39
120160,Fully Paid,20000,59,,0,10614.53
120161,Current,12000,,13,0,10518.43
120165,Fully Paid,25000,,,0,6261.22
120166,Fully Paid,30000,32,14,0,7667.82
120167,Fully Paid,12000,,,0,6033.17
120168,Fully Paid,8000,19,,0,6598.86
120172,Fully Paid,20000,30,63,0,18797.62
120174,Current,8000,7,,0,5145.64
120175,Fully Paid,20000,58,,0,1241.19
120179,Fully Paid,30000,29,,0,13489.26
120183,Fully Paid,5000,62,21,0,3739.89
120184,Current,15000,35,33,0,1508.14
120187,Fully Paid,5000,,51,0,445.16
120190,Fully Paid,30000,,58,0,22561.77
120194,Fully Paid,30000,,,0,18056.44
120195,Current,5000,,,0,873.2
120196,Fully Paid,5000,49,,0,1326.48
120198,Fully Paid,8000,,,0,270.88
120201,Fully Paid,8000,42,13,0,4842.79
120202,Fully Paid,20000,22,57,0,6561.5
120203,Fully Paid,8000,26,,0,2369.71
120204,Fully Paid,12000,56,,0,4912.14
120207,Current,20000,53,,0,12746.02
120211,Fully Paid,25000,44,,0,24318.74
120212,Current,5000,52,,0,906.49
120213,Fully Paid,10000,40,,0,5938.63
120217,Fully Paid,30000,,70,0,6985.99
120218,Fully Paid,12000,,,0,364.31
120219,Fully Paid,30000,28,36,0,1925.58
120222,Current,8000,58,,0,4567.92
120224,Current,20000,,,0,17786.51
120225,Fully Paid,12000,,,0,4405.21
120228,Fully Paid,25000,,,0,6232.11
120230,Fully Paid,5000,66,11,0,1933.26
120234,Fully Paid,12000,,,0,124.55
120235,Fully Paid,25000,,54,0,12722.01
120238,Fully Paid,30000,,,0,26605
120239,Fully Paid,15000,52,,0,12387.38
120242,Fully Paid,10000,30,,0,8630.97
120243,Fully Paid,5000,,52,0,3691.62
120244,Fully Paid,30000,67,56,0,15819.74
120246,Fully Paid,30000,,1,0,3434.35
120248,Fully Paid,20000,2,12,0,2043.54
;;;;
run;

data lib.loan_data_2015_test;
  infile datalines dsd truncover;
  length id 8 loan_status $40 funded_amnt 8 mths_since_last_delinq 8 mths_since_last_record 8 recoveries 8 total_rec_prncp 8;
  input id loan_status funded_amnt mths_since_last_delinq mths_since_last_record recoveries total_rec_prncp;
datalines4;
120169,Default,5000,,,0,459.71
120178,Charged Off,12000,4,84,265.48,10141.8
120188,Default,20000,,,0,15716.51
120199,Default,15000,,,0,11184.82
120214,Does not meet the credit policy. Status:Charged Off,30000,,,5124,16724.67
120227,Does not meet the credit policy. Status:Charged Off,5000,,90,205.73,736.1
120237,Charged Off,12000,,,2488.43,394.68
120151,Fully Paid,15000,,,0,10484.92
120156,Fully Paid,8000,15,60,0,216.34
120163,Fully Paid,25000,66,44,0,22963.7
120170,Fully Paid,15000,,30,0,909.92
120181,Fully Paid,30000,25,47,0,1307.57
120192,Fully Paid,15000,42,22,0,6634.22
120200,Fully Paid,30000,,12,0,24457.23
120206,Fully Paid,5000,33,49,0,3883.04
120215,Fully Paid,5000,,50,0,3890.47
120223,Fully Paid,20000,59,,0,3243.87
120232,Fully Paid,8000,,,0,939.58
120240,Fully Paid,20000,31,5,0,8103.04
120247,Fully Paid,15000,,15,0,11084.97
;;;;
run;

