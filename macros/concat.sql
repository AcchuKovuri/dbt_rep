{%macro concatdata(col1,col2)%}
{{col1}}||'_'||{{col2}}
{%endmacro%}