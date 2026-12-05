nv_size() {
    awk -v k="$1" 'BEGIN {
        if (k >= 1073741824) printf "%.1fT\n", k / 1073741824
        else if (k >= 1048576) printf "%.1fG\n", k / 1048576
        else if (k >= 1024) printf "%.0fM\n", k / 1024
        else printf "%.0fK\n", k
    }'
}

nv_duration() {
    days=$(( $1 / 86400 ))
    hours=$(( $1 % 86400 / 3600 ))
    minutes=$(( $1 % 3600 / 60 ))
    if [ "$days" -gt 0 ]; then
        echo "${days}d ${hours}h ${minutes}m"
    elif [ "$hours" -gt 0 ]; then
        echo "${hours}h ${minutes}m"
    else
        echo "${minutes}m"
    fi
}
