/* Adapted from "Bankruptcy Code (1).sas" (muditagarg/Company-Bankruptcy).
   Reproduces the script's final modeling stage: after stepwise selection
   on the balanced sample, the source script narrows to a 5-variable
   working set (work.final), log-transforms the skewed NetWorthTurnoverRate
   ratio, and refits PROC LOGISTIC on the transformed variable -- unchanged
   from the source. The CSV import is replaced with an inline DATA step
   since run_jenner.sh uploads only this bundle's SAS source text. */

data work.bankruptcy;
  input bankrupt 'NetIncometoTotalAssets'n 'CashFlowtoLiability'n 'CashTurnoverRate'n 'Npbeforetax'n 'FixedAssetsTurnoverFreq'n 'Cash'n 'NetValuePerShare(C)'n 'Assets'n 'RetainedEarningstototalAssets'n 'NetWorthTurnoverRate(times)'n;
  datalines;
0 0.34307 0.46668 0.28505 0.35076 0.47299 0.15719 0.37498 0.35413 0.31869 0.50011
0 0.17957 0.2776 0.44321 0.34673 0.44729 0.28088 0.62441 0.3326 0.37533 0.4758
0 0.31089 0.37946 0.33692 0.53016 0.33904 0.46592 0.3003 0.44026 0.41555 0.35035
1 0.13128 0.07574 0.41418 0.17606 0.28648 0.39014 0.19954 0.36783 0.0712 0.242
0 0.52749 0.30149 0.5021 0.28609 0.41589 0.5208 0.56343 0.4268 0.42402 0.39474
0 0.47429 0.5663 0.49449 0.45682 0.39485 0.45611 0.50863 0.40704 0.34464 0.56448
0 0.20125 0.31604 0.35466 0.41591 0.33527 0.34938 0.40678 0.33491 0.25461 0.38293
0 0.51821 0.57548 0.51687 0.20955 0.279 0.2725 0.19616 0.46715 0.22008 0.44815
0 0.45539 0.3897 0.41933 0.34668 0.42498 0.52317 0.34017 0.49549 0.21224 0.3183
0 0.29445 0.39029 0.48686 0.26536 0.26528 0.36228 0.44035 0.40832 0.40203 0.20522
0 0.43459 0.5086 0.3499 0.34338 0.21295 0.39871 0.61022 0.35593 0.2285 0.35989
0 0.34899 0.4135 0.6051 0.34583 0.27463 0.29429 0.3855 0.3644 0.55985 0.43977
1 0.29523 0.001 0.3997 0.2751 0.20261 0.57034 0.45941 0.4676 0.1293 0.32029
0 0.43773 0.46612 0.52683 0.22316 0.56652 0.55152 0.49674 0.30751 0.34659 0.57137
0 0.4251 0.18403 0.31638 0.43541 0.2319 0.28645 0.51451 0.42902 0.54356 0.37139
0 0.44897 0.39291 0.29544 0.26721 0.4755 0.54158 0.28746 0.59125 0.49227 0.40532
1 0.20004 0.18808 0.22713 0.22223 0.52917 0.36798 0.53264 0.29991 0.1563 0.27638
0 0.45908 0.34223 0.42463 0.62137 0.55452 0.30481 0.32893 0.31082 0.26494 0.35695
0 0.50138 0.54522 0.45101 0.49405 0.31298 0.25206 0.5238 0.521 0.34125 0.42442
1 0.19571 0.2171 0.23368 0.19438 0.49232 0.43399 0.35515 0.29853 0.10785 0.19406
0 0.50262 0.50268 0.33508 0.65722 0.52088 0.25258 0.28268 0.46728 0.28508 0.51191
1 0.13874 0.14115 0.31257 0.001 0.569 0.21743 0.43129 0.32219 0.08258 0.03703
0 0.33979 0.59505 0.38144 0.43364 0.33177 0.57315 0.29211 0.60294 0.3273 0.364
0 0.26488 0.36547 0.2896 0.60802 0.51246 0.45273 0.43003 0.30449 0.22096 0.39224
0 0.23523 0.44331 0.2626 0.28149 0.56495 0.46159 0.37679 0.29617 0.37322 0.42996
0 0.41049 0.24106 0.41533 0.58753 0.16886 0.44904 0.41921 0.3952 0.30842 0.41809
0 0.1498 0.48976 0.47658 0.33204 0.48946 0.42358 0.30651 0.49298 0.29597 0.29794
0 0.51028 0.46585 0.37578 0.40656 0.40087 0.40456 0.40155 0.45862 0.55696 0.4697
0 0.37575 0.19992 0.31731 0.40377 0.37274 0.36099 0.59333 0.24697 0.35356 0.52102
0 0.52273 0.51689 0.64546 0.44327 0.39531 0.35096 0.22718 0.31558 0.40744 0.5132
0 0.28061 0.41517 0.29785 0.49072 0.5563 0.41923 0.3502 0.24046 0.40777 0.56076
1 0.23956 0.19279 0.35326 0.09382 0.29045 0.58409 0.27181 0.45741 0.15644 0.2938
0 0.24889 0.38908 0.37657 0.59617 0.26087 0.23792 0.57492 0.45268 0.50867 0.53957
0 0.3939 0.50418 0.41107 0.23414 0.47658 0.47296 0.21807 0.38169 0.29425 0.48042
1 0.2385 0.03822 0.27153 0.11427 0.37858 0.48073 0.27216 0.40258 0.35003 0.001
0 0.39108 0.63013 0.54795 0.42832 0.48734 0.14547 0.23426 0.24972 0.63126 0.32989
0 0.4778 0.52904 0.35849 0.28318 0.40973 0.37953 0.40949 0.36626 0.25436 0.4126
0 0.47484 0.46587 0.42497 0.38071 0.32491 0.37969 0.34445 0.39366 0.49563 0.23126
0 0.422 0.53247 0.204 0.56451 0.46372 0.435 0.29793 0.59569 0.31541 0.50154
1 0.30037 0.09899 0.29668 0.03219 0.62123 0.2857 0.43433 0.33896 0.12771 0.15284
;
run;

title"applying step wise regression on the balanced dataset";

proc logistic data=work.bankruptcy;
model bankrupt = 'RetainedEarningstototalAssets'n 'NetIncometoTotalAssets'n  'CashFlowtoLiability'n  'CashTurnoverRate'n 
                 'Npbeforetax'n 'NetValuePerShare(C)'n    'FixedAssetsTurnoverFreq'n 'Cash'n 
                  'Assets'n 'NetWorthTurnoverRate(times)'n/ selection=stepwise; 
                  run;

data work.final;
set work.bankruptcy;
keep  'Npbeforetax'n 'CashFlowtoLiability'n  'CashTurnoverRate'n
                  'Assets'n 'NetWorthTurnoverRate(times)'n bankrupt;
                  run;

proc corr data=work.final;
run;

proc logistic data=work.final;
model bankrupt=   'CashFlowtoLiability'n  'CashTurnoverRate'n  'Npbeforetax'n 
                  'Assets'n 'NetWorthTurnoverRate(times)'n/rsquare;
                  run;

data work.transform;
	set WORK.final;
	'log_NetWorthTurnoverRate(times)'n=log('NetWorthTurnoverRate(times)'n);
run;

proc univariate data=work.transform;
 histogram/normal;
 run;

proc sort data=WORK.transform out=WORK.TempSorted;
	by Bankrupt;
run;

proc boxplot data=WORK.TempSorted;
	plot ( 'CashFlowtoLiability'n  'CashTurnoverRate'n  'Npbeforetax'n  
                  'Assets'n 'log_NetWorthTurnoverRate(times)'n )*Bankrupt / boxstyle=schematic;
run;

proc logistic data=work.transform;
model bankrupt =   'CashFlowtoLiability'n  'CashTurnoverRate'n  'Npbeforetax'n  
                  'Assets'n 'log_NetWorthTurnoverRate(times)'n  / rsquare;  run;
