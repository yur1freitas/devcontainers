VERSION_PATTERN='[0-9]+\.[0-9]+\.[0-9]+'

check_filepath() {
    filepath="$1"

    if [ ! -f "$filepath" ]; then
        printf '%s\n' "Não foi possível encontrar o arquivo: $filepath" >&2
        exit 1
    fi 
} 

get_dockerfile_path() {
    name="$1"

    filepath="$(pwd)/src/$name/Dockerfile"
    check_filepath $filepath

    printf "$filepath"
}

get_dockerfile_version() {
    filepath="$1"
    check_filepath $filepath
    
    version=$(sed -nE "s/^ARG IMAGE_VERSION=($VERSION_PATTERN).*/\1/ip" $filepath)
    
    if [ -z "$version" ]; then
        printf '%s\n' "Não foi possível encontrar a versão em: $filepath" >&2
        exit 1
    fi
    
    printf "$version"
}
