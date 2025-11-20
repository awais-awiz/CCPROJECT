%{
#include <stdio.h>
int line_no = 1;
FILE *errorFile;
FILE *tokenFile;
%}

%option noyywrap

%%
\n      { line_no++; fprintf(tokenFile, "\n"); }

"aam"     { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"khaas"     { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"mahmi"       { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"amal"     { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"jadeed"      { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"iza"      { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"walla_iza"   { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"walla"     { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"haza"      { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"shuff"    { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"irjaa"      { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"sinf"     { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"farigh" { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"sahih"     { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"ghalt" { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }
"bnao" { fprintf(tokenFile, "<KEYWORD:%s>", yytext); printf("Line %d: KEYWORD -> %s\n", line_no, yytext); }

[a-zA-Z_][a-zA-Z0-9_]* { fprintf(tokenFile, "<ID:%s>", yytext); printf("Line %d: IDENTIFIER -> %s\n", line_no, yytext); }

[0-9]+  { fprintf(tokenFile, "<INT:%s>", yytext); printf("Line %d: INTEGER -> %s\n", line_no, yytext); }
[0-9]+\.[0-9]+ { fprintf(tokenFile, "<FLOAT:%s>", yytext); printf("Line %d: FLOAT -> %s\n", line_no, yytext); }
[0-9]+(\.[0-9]+)?[eE][+-]?[0-9]+ { fprintf(tokenFile, "<EXP:%s>", yytext); printf("Line %d: EXPONENTIAL -> %s\n", line_no, yytext); }

\"([^\\\"]|\\.)*\" { fprintf(tokenFile, "<STR:%s>", yytext); printf("Line %d: STRING -> %s\n", line_no, yytext); }
\'([^\\\']|\\.)\'  { fprintf(tokenFile, "<CHAR:%s>", yytext); printf("Line %d: CHARACTER -> %s\n", line_no, yytext); }

">="    { fprintf(tokenFile, "<OP:%s>", yytext); printf("Line %d: OPERATOR -> %s\n", line_no, yytext); }
"<="     { fprintf(tokenFile, "<OP:%s>", yytext); printf("Line %d: OPERATOR -> %s\n", line_no, yytext); }
"=="    { fprintf(tokenFile, "<OP:%s>", yytext); printf("Line %d: OPERATOR -> %s\n", line_no, yytext); }
"!="    { fprintf(tokenFile, "<OP:%s>", yytext); printf("Line %d: OPERATOR -> %s\n", line_no, yytext); }
"++"    { fprintf(tokenFile, "<OP:%s>", yytext); printf("Line %d: OPERATOR -> %s\n", line_no, yytext); }
"--"    { fprintf(tokenFile, "<OP:%s>", yytext); printf("Line %d: OPERATOR -> %s\n", line_no, yytext); }
"="     { fprintf(tokenFile, "<PUNC:%s>", yytext); printf("Line %d: PUNCTUATION -> %s\n", line_no, yytext); }



"{"     { fprintf(tokenFile, "<PUNC:%s>", yytext); printf("Line %d: PUNCTUATION -> %s\n", line_no, yytext); }
"}"     { fprintf(tokenFile, "<PUNC:%s>", yytext); printf("Line %d: PUNCTUATION -> %s\n", line_no, yytext); }
"("     { fprintf(tokenFile, "<PUNC:%s>", yytext); printf("Line %d: PUNCTUATION -> %s\n", line_no, yytext); }
")"     { fprintf(tokenFile, "<PUNC:%s>", yytext); printf("Line %d: PUNCTUATION -> %s\n", line_no, yytext); }
";"     { fprintf(tokenFile, "<PUNC:%s>", yytext); printf("Line %d: PUNCTUATION -> %s\n", line_no, yytext); }

[ \t]+  ; /* Skip whitespace */

.       { fprintf(tokenFile, "<ERROR:%s>", yytext); 
          printf("Line %d: ERROR -> %s (invalid token)\n", line_no, yytext);
          fprintf(errorFile, "Line %d: ERROR -> %s (invalid token)\n", line_no, yytext); }
%%

int main() {
    errorFile = fopen("errors.txt", "w");
    tokenFile = fopen("tokens.txt", "w");
    if (!errorFile || !tokenFile) {
        printf("Cannot open output files for writing.\n");
        return 1;
    }
    yylex();
    fclose(errorFile);
    fclose(tokenFile);
    return 0;
}
