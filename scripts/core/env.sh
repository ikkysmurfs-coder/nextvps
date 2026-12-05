NV_VERSION="1.2"
NV_HOSTNAME="nextvps"

nv_arch() {
    case "$(uname -m)" in
        x86_64) echo "amd64" ;;
        aarch64) echo "arm64" ;;
        *) return 1 ;;
    esac
}
