while :; do
  percent=$(vmstat 1 2 | tail -1 | awk '{ printf("%.1f", 100 - $15) }')
  okpanel custom 1 "  $percent%"
  sleep 20
done