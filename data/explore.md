1.) the data set has 36860 lines, and 5 columns, using (wc -l clean.csv) and (head clean.csv). it is also 4.7 Mb big using (du -h clean.csv) (disk usage)





2.) using the head clean.csv, the structure of the data is comma seperated format, with episodes, names, dialog, the dialog contains scripts of the ponys talking
and also contains a few special characters that are not needed


3.) it covers 198 episodes using: (csvtool col 1 clean.csv | sort -u | wc -l )


4.) i found weird special characters that may interrupt further analysis using grep: grep -E '[<>]' clean.csv, so alot of <UTF9007> type of stuff that is unicode


