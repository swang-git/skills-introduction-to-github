#!/bin/bash
if [ $# -ne 1 ]; then
  # echo "Usage: $0 [database name]"
  echo "Please provide database name"
  exit
fi
db=$1
dd=`date +%a`
##_target_file=/f36/bak/db/dumpz_${dd}_${db}.sql.gz
##_target_file=/home/swang/bak/db/dumpz_${dd}_${db}.sql.gz
##target_file=/run/media/swang/Seagate/BAK/db/dumpz_${dd}_${db}.sql.gz
target_file=/home/swang/bak/db/dumpz_${dd}_${db}.sql.gz

echo dumping database $target_file $argv

mariadb-dump -B $db --routines -pYbsjll11 | gzip > $target_file &
# mysqldump -B $db --routines -pYbsjll11 | gzip > $target_file &
#mysqldump -uswang -pVVKKll11## -B $db --routines | gzip > $target_file &
# if [ $db = "golf" ]; then
#   mysqldump -uswang -pVVKKll11## -B $db --skip-comments --skip-opt --complete-insert --add-drop-table | gzip > $target_file & // dump file too big
#   ##echo "AA $db"
# else
#   mysqldump -uswang -pVVKKll11## -B $db --routines | gzip > $target_file &
#   ##echo "BB $db"
# fi

## use following for loading views from golf to golf_dev
# mysqldump golf alias_handicaps -uswang -pVVKKll11##|mysql -B golf_dev -pVVKKll11##
# mysqldump golf alias_handicap_KJ_view -uswang -pVVKKll11##|mysql -B golf_dev -pVVKKll11##
# mysqldump golf alias_handicap_view -uswang -pVVKKll11##|mysql -B golf_dev -pVVKKll11##
# mysqldump golf match_player_handicaps_view -uswang -pVVKKll11##|mysql -B golf_dev -pVVKKll11##

macmIP=`cat /tmp/macminiIP.txt`
# if [ $db == "golf" ]; then
#    mariadb-dump -uswang -pYbsjll11 -B $db --routines | mariadb -uswang -pYbsjll11 -h$macmIP
# fi

# if [ $db == "prod" ]; then
#    mariadb-dump -uswang -pYbsjll11 -B $db -h $macmIP --routines | mariadb -uswang -pYbsjll11
# fi

