/* jenner-check bundle t001_data_prep
 *
 * Derived from: STAT6250-01_w18-team-4_project1_data_preperation.sas
 * (stat6250-w18/team-4_project1)
 *
 * The original script pulls "Stack Overflow refined data.xlsx" over the
 * wire with PROC HTTP + PROC IMPORT (a 143-column, 3000-row extract of the
 * public Kaggle "Stack Overflow Developer Survey, 2017" dataset) before
 * building the 11-column analytic file. That network fetch is replaced here
 * with a small inline DATALINES excerpt of the same 11 columns, sampled
 * directly from the repo's own Stack Overflow refined data.xlsx (25 of its
 * 3000 real survey rows -- self-reported category answers and a synthetic
 * sequential respondent id, no personal data). Everything downstream --
 * PROC FORMAT, the nodupkey PROC SORT, the analytic DATA step's KEEP/RETAIN,
 * and every PROC FREQ + PROC SORT pair that follows -- is the author's code,
 * unmodified.
 */

* create output formats;
proc format;
    value YearsProgram_bins
        2-5="Junior"
        6-10="Senior"
        11-15="Staff"
        16-20="Manager"
    ;
    value Percent_Eligible_FRPM_K12_bins
        low-<3="Not Satisfied"
        3-<6="Somewhat Satisfied"
        6-<9="Quite Satisfied"
        9-10="Happy"
	other='NA'
    ;
run;

* --- jenner-check substitution: build StackO_raw from a real 25-row
      excerpt of the repo's own xlsx instead of fetching it over PROC HTTP --;
data StackO_raw;
    infile datalines dsd dlm='|' missover;
    length Respondent 8 MajorUndergrad $ 70 FormalEducation $ 70
           YearsProgram $ 20 DeveloperType $ 120 Professional $ 60
           Country $ 20 WorkStart $ 10 HaveworkedLanguage $ 90
           VersionControl $ 30 Salary 8;
    input Respondent MajorUndergrad FormalEducation YearsProgram
          DeveloperType Professional Country WorkStart
          HaveworkedLanguage VersionControl Salary;
    datalines;
1|NA|Secondary school|2 to 3 years|NA|Student|United States|NA|Swift|NA|.
2|Computer science or software engineering|Some college/university study without earning a bachelor's degree|9 to 10 years|NA|Student|United Kingdom|NA|JavaScript; Python; Ruby; SQL|Git|.
3|Computer science or software engineering|Bachelor's degree|20 or more years|Other|Professional developer|United Kingdom|NA|Java; PHP; Python|Mercurial|113750
4|A non-computer-focused engineering discipline|Doctoral degree|14 to 15 years|NA|Professional non-developer who sometimes writes code|United States|NA|Matlab; Python; R; SQL|Git|.
5|Computer science or software engineering|Master's degree|20 or more years|Mobile developer; Graphics programming; Desktop applications developer|Professional developer|Switzerland|NA|NA|NA|.
6|NA|Secondary school|6 to 7 years|NA|Student|New Zealand|NA|JavaScript; PHP; Rust|Git|.
7|A non-computer-focused engineering discipline|Master's degree|9 to 10 years|NA|Professional non-developer who sometimes writes code|United States|NA|Matlab; Python|NA|.
8|Computer science or software engineering|Master's degree|10 to 11 years|Web developer|Professional developer|Poland|Noon|CoffeeScript; Clojure; Elixir; Erlang; Haskell; JavaScript; Python; Ruby|Git|.
9|Computer science or software engineering|Bachelor's degree|13 to 14 years|Web developer; Mobile developer|Professional developer|Colombia|NA|C#; JavaScript|Git|.
10|Computer science or software engineering|Master's degree|13 to 14 years|Mobile developer; Desktop applications developer|Professional developer|France|NA|Objective-C; Swift|Git|.
11|A social science|Bachelor's degree|12 to 13 years|NA|Professional non-developer who sometimes writes code|United States|NA|R; SQL|Git|.
12|Computer science or software engineering|Bachelor's degree|13 to 14 years|Web developer|Professional developer|Canada|NA|NA|NA|.
13|Mathematics or statistics|Bachelor's degree|20 or more years|NA|Used to be a professional developer|United Kingdom|NA|C; C++; Java|Zip file back-ups|.
14|Computer science or software engineering|Some college/university study without earning a bachelor's degree|15 to 16 years|Web developer|Professional developer|Germany|NA|Java; JavaScript; Ruby; SQL|Git|.
15|Computer engineering or electrical/electronics engineering|Professional degree|20 or more years|Embedded applications/devices developer|Professional developer|United Kingdom|NA|Assembly; C; C++|Git|.
16|NA|Primary/elementary school|11 to 12 years|Desktop applications developer|Professional developer|United States|NA|JavaScript; VB.NET|Git|.
17|NA|Secondary school|8 to 9 years|Web developer|Professional developer|United Kingdom|NA|JavaScript|NA|.
18|Computer science or software engineering|Bachelor's degree|20 or more years|Web developer; Embedded applications/devices developer; DevOps specialist; Quality assurance engineer; Other|Professional developer|United States|NA|C; Clojure; JavaScript; Matlab; Rust; SQL; Swift|NA|.
19|Computer science or software engineering|Bachelor's degree|2 to 3 years|Web developer|Professional developer|United States|NA|NA|NA|82500
20|A natural science|Doctoral degree|12 to 13 years|Data scientist; Other|Professional developer|Greece|Noon|Perl; Python|Git|.
21|Computer science or software engineering|Bachelor's degree|5 to 6 years|Web developer|Professional developer|Brazil|NA|NA|NA|.
22|A natural science|Bachelor's degree|20 or more years|Web developer; Mobile developer; Desktop applications developer; DevOps specialist; Other|Professional developer|United Kingdom|NA|C#; JavaScript; SQL|Team Foundation Server|.
23|Computer engineering or electrical/electronics engineering|Bachelor's degree|10 to 11 years|Other|Professional developer|Israel|NA|Java|Git|100764
24|NA|Secondary school|9 to 10 years|Web developer|Professional developer|Italy|NA|PHP; SQL|Git|.
25|Computer science or software engineering|Master's degree|18 to 19 years|Web developer; Other|Professional developer|Belgium|NA|NA|NA|.
;
run;


* check raw dataset for duplicates with respect to its primary key;
proc sort
        nodupkey
        data=StackO_raw
        dupout=StackO_raw_dups
        out=_null_
    ;
    by
        Respondent

    ;
run;


* build analytic dataset from StackO_raw dataset with the least number of
columns(11)and minimal cleaning/transformation needed to address research
questions in corresponding data-analysis files;

data StackO_analytic_file;
    retain
        	Respondent
		MajorUndergrad
		FormalEducation
		YearsProgram
		DeveloperType
		Professional
		Country
		WorkStart
		HaveworkedLanguage
		VersionControl
		Salary
    ;
    keep
       		Respondent
		MajorUndergrad
		FormalEducation
		YearsProgram
		DeveloperType
		Professional
		Country
		WorkStart
		HaveworkedLanguage
		VersionControl
		Salary
	;
    set StackO_raw;
run;


*
Creating files that will be used as part of data analysis by SB.
;

*
Use PROC FREQ procedure to generate a frequency table for the
different version control tools.And use PROC SORT procedure to get the top 5
version control tools.
;
proc freq
    data=StackO_analytic_file noprint
    ;
    tables
        VersionControl / out=FreqVCTCount  list
    ;
run;

proc sort
    data=FreqVCTCount
    out=FreqVCTCount_Desc
    ;
    by
        descending percent
    ;
run;


*
Use PROC FREQ procedure to generate a frequency table for the
professionals that contribute on stack overflow. And use PROC SORT procedure to get the frequencies in
descending order.
;
proc freq
    data=StackO_analytic_file noprint
    ;
    table
        Professional / out=FreqPROFCount  list
    ;
run;

proc sort
    data=FreqPROFCount
    out=FreqPROFCount_Desc
    ;
    by
        descending percent
    ;
run;


*
Use PROC FREQ procedure to generate a frequency table for the
range of years of programming of professionals on stack overflow. And use PROC SORT procedure to get the top
5 ranges of programming years.
;
proc freq
    data=StackO_analytic_file noprint
    ;
    table
        YearsProgram / out=FreqPYCount  list
    ;
run;

proc sort
    data=FreqPYCount
    out=FreqPYCount_Desc
    ;
    by
        descending percent
    ;
run;


*
Creating files that will be used as part of data analysis by AA.
;

*
Use PROC FREQ procedure to generate a frequency table, and use
PROC SORT to sort the column DeveloperType.
;
proc freq
        data=StackO_analytic_file noprint
    ;
    tables
        DeveloperType / out=FreqDevCount  list
    ;
run;

proc sort
    data=FreqDevCount
	    out=FreqDevCount_Desc
	;
	by
	    descending percent
	;
run;


*
Use PROC FREQ procedure to generate a frequency table, and use
PROC SORT to sort the column Country.
;
proc freq
        data=StackO_analytic_file noprint
    ;
    tables
        Country / out=FreqCountryCount  list
    ;
run;

proc sort
    data=FreqCountryCount
	    out=FreqCountryCount_Desc
	;
	by
	    descending Country
	;
run;


*
Use PROC FREQ procedure to generate a frequency table, and use
PROC SORT to sort the column FormalEducation.
;
proc freq
        data=StackO_analytic_file noprint
    ;
    tables
        FormalEducation / out=FreqFeCount  list
    ;
run;

proc sort
    data=FreqFeCount
	    out=FreqFeCount_Desc
	;
	by
	    descending FormalEducation
	;
run;



*
Creating files that will be used as part of data analysis by DF.
;

*
Use PROC FREQ procedure to generate a frequency table, and use
PROC SORT to sort the column MajorUndergrad.
;
proc freq
        data=StackO_analytic_file noprint
    ;
    tables
        MajorUndergrad / out=FreqMajCount  list
    ;
run;

proc sort
    data=FreqMajCount
	    out=FreqMajCount_Desc
	;
	by
	    descending percent
	;
run;


*
Use PROC FREQ procedure to generate a frequency table, and use
PROC SORT to sort the column HaveworkedLanguage.
;
proc freq
        data=StackO_analytic_file noprint
    ;
    tables
        HaveworkedLanguage / out=FreqWanCount  list
    ;
run;

proc sort
    data=FreqWanCount
	    out=FreqWanCount_Desc
	;
	by
	    descending percent
	;
run;


*
Use PROC FREQ procedure to generate a frequency table, and use
PROC SORT to sort the column Salary.
;
proc freq
        data=StackO_analytic_file noprint
    ;
    tables
        Salary / out=FreqsalaryCount  list
    ;
run;

proc sort
    data=FreqsalaryCount
	    out=FreqsalaryCount_Desc
	;
	by
	    descending percent
	;
run;

* jenner-check: print one summary table so the run produces a visible listing;
proc print data=FreqVCTCount_Desc;
run;
