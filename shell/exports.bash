# EDITOR/BROWSER live in mise global config [env] (~/.config/mise/config.toml)

append_path() {
	case ":$PATH:" in
	*":$1:"*) ;;
	*) export PATH="$PATH:$1" ;;
	esac
}

prepend_path() {
	case ":$PATH:" in
	*":$1:"*) ;;
	*) export PATH="$1:$PATH" ;;
	esac
}
