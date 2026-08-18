/* jenner-check bundle t004_analysis_sb
 *
 * Derived from: STAT6250-01_w18-team-4_project1_data_analysis_by_SB.sas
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

title1
'Research Question: What are the 5 most popular version control tools among the Stack Overflow users?'
;

title2
'Rationale: This should help identify the most important/in-demand version control tools that programmers make use of and that new programmers should know in order to succeed in their field.'
;

footnote1
'Based on the below output, 5 version control tools have been identified, out of which "git" is used the most.' 
;

footnote2
'However, this is perhaps only a randomly selected sample of 3000 respondents out of 64000.'
;

*
Methodology: Use PROC PRINT to get top 5 version control tools used by 
programmers of stack overflow.

Limitations: Since the data is based on a survey, there were many fields that 
had NA for an answer. Because of that, even NA is one of the top 5 results in 
the SORT procedure.

Possible Follow-up Steps: Perhaps applying analysis result on the whole dataset 
and then find the true results. Better handle the 'NA' values in the next survey.
;

proc print
    data=FreqVCTCount_Desc (obs=5)
    ;
run;
title;
footnote;



title1
'Research Question: Which professionals contribute more on Stack Overflow?'
;

title2
'Rationale: This would help to understand the popularity of Stack Overflow among different professionals. And this information would help stack overflow to know their audience in order to provide relevent advertisements to them.'
;

footnote1
'Based on the below output, profesional developers tops the list, followed by others.'
;

footnote2
'Moreover, there are a lot of "NA" values, which hinders the results of the analysis. And makes it difficult to take right business decisions.'
;

*
Methodology: Use PROC PRINT statement to print the list of professionals 
contributing to stack overflow.

Limitations: Since the data is based on a survey, there were limited options
available. 

Possible Follow-up Steps: Cleaning the datset to avoid 'NA' values.
;

proc print
	data=FreqPROFCount_Desc
	;
run;
title;
footnote;



title1
'Research Question: What are the top 5 ranges of years of programming experience for the respondents?'
;

title2
'Rationale: This would help stack Overflow to know what is the experience level of its audience. The result will help in posting relevent job opportunities to the right audience.'
;

footnote1
'Based on the below output, professionals with more than 20 years of experience contribute the most on stack overflow.'
;

footnote2
'However, the dataset represents only a small sample of the original data. So results cannot be generalised 100% onto the whole data.'
;

*
Methodology: Use PROC PRINT statement to print the top 5 ranges 
of programming years of respondents contributing to stack overflow.

Limitations: Since the data is based on a survey, there were many fields 
that had 'NA' for an answer. Because of that, even 'NA' is one of the top
5 results in the result.

Follow-up Steps: A possible follow-up to this approach could be again to 
carefully avoid the 'NA' values.
;

proc print
	data=FreqPYCount_Desc (obs=5)
	;	
run;
title;
footnote;
