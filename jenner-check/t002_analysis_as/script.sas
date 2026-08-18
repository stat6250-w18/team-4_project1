/* jenner-check bundle t002_analysis_as
 *
 * Derived from: STAT6250-01_w18-team-4_project1_data_analysis_by_AS.sas
 * (stat6250-w18/team-4_project1)
 *
 * The original script %include's data_preperation.sas to build
 * StackO_analytic_file, then answers three research questions with
 * PROC PRINT. Here the %include is inlined and its PROC HTTP xlsx fetch
 * is replaced with a real 25-row excerpt of the repo's own
 * 'Stack Overflow refined data.xlsx' (same substitution as t001). The
 * three titled/footnoted PROC PRINT research questions below are the
 * author's code, unmodified.
 */

* --- jenner-check substitution: build StackO_raw from a real 25-row
      excerpt of the repo's own xlsx instead of fetching it over PROC HTTP
      (the original data_preperation.sas %include target) --;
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

title1
'Research Question: What are the top 3 DeveloperType among StackOverflow Users?'
;

title2
'Rationale: This helps explain the developers in most demand'
;

footnote1
'Web Developer is the common developertype being seen across the industry' 
;

footnote2
'Further we can see that Graphics Designer is the least common across the industry' 
;

*
Methodology:Use PROC PRINT to print the 3 observations.

Limitations: This methodology does not account for fields with missing 
[NA] values.

Possible Follow-up Steps: Better handling of missing data.IF ELSE condition.
;

proc print
    data=FreqDevCount_Desc (obs=3)
	;
run;
title;
footnote;



title1
'Research Question: Which country are the maximumnumber of stack overflow users from ?'
;

title2
'Rationale: This should help identify the users from the countries that have surveyed.'
;

footnote1
'US has the maximum number of respondents followed by UK.' 
;

footnote2
'Data is a subset [3000] of 64000.'
;

*
Methodology: Use PROC PRINT to print the 5 observations.

Limitations: Since we have used limited data set 3000 of 64000 results may not be 
accurate.

Possible Follow-up Steps: Bump up the data set and compare with historical data.
;

proc print
    data=FreqCountryCount_Desc (obs=5)
	;
run;
title;
footnote;



title1
'Research Question: How many users have Bachelors,Masters and Doctoral as FormalEducation ?'
;

title2
'Rationale: This should help identify the users who have completed 4+ years of college.'
;

footnote1
'There are 1359 users with Bachelors degree followed by 560 Masters and 70 Doctorates.' 
;

footnote2
'Data is a subset [3000] of 64000.'
;

*
Methodology:Use PROC PRINT to print the 10 observations

Limitations: Since we have used limited data set 3000 of 64000 results may not 
be accurate.

Possible Follow-up Steps: Bump up the data set and compare with historical data .
;

proc print
    data=FreqFeCount_Desc (obs=10)
	;
run;
title;
footnote;
