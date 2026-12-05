nv_traffic() {
    awk -v column="$1" '
        NR > 2 { sub(/^[ \t]+/, ""); split($0, part, ":"); if (part[1] != "lo") { split(part[2], value, " "); sum += value[column] } }
        END { printf "%.0f\n", sum / 1024 }
    ' /proc/net/dev 2>/dev/null || echo 0
}
