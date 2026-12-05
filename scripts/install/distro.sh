NV_DISTROS="1:Ubuntu:ubuntu
2:Debian:debian
3:Alpine Linux:alpine
4:Fedora:fedora
5:Kali Linux:kali
6:Arch Linux:archlinux
7:Rocky Linux:rockylinux
8:Linux Mint:mint"

nv_distro_count() {
    echo "$NV_DISTROS" | grep -c .
}

nv_distro_field() {
    echo "$NV_DISTROS" | awk -F: -v n="$1" -v f="$2" '$1 == n { print $f }'
}

nv_version_label() {
    label=$(curl -s -m 10 "$DISTRO_MAP_URL/distro/$1/$2" | jq -r 'if .error then empty else .label // empty end' 2>/dev/null)
    echo "${label:-$2}"
}

nv_version_list() {
    curl -fsSL "$BASE_URL/$1/" | grep -o 'href="[^"]*/"' | sed 's/^href="//; s/\/"$//; s/^\.\///' | grep -v -e '/' -e '^\.\.$' -e '^$'
}
