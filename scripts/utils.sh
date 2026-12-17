VERSION_PATTERN='[0-9]+\.[0-9]+\.[0-9]+'

check_filepath() {
    filepath="$1"

    if [ ! -f "$filepath" ]; then
        printf '%s\n' "Não foi possível encontrar o arquivo: $filepath" >&2
        exit 1
    fi 
} 

check_version() {
    if [ -z "$version" ]; then
        printf '%s\n' "A versão não pode ser vazia: $version" >&2
        exit 1
    fi

    re="^${VERSION_PATTERN}$"

    if [[ ! $version =~ $re ]]; then
        printf '%s\n' "A versão é inválida: $version" >&2
        exit 1
    fi
}

bump_version() { 
    version="$1"

    check_version $version

    IFS=. read -r year month build <<< "$version"
    
    y=$(date +%Y)
    m=$(date +%m)
    
    if (( 10#$year == y && 10#$month == 10#$m )); then
      build=$((10#$build + 1))
    else
      build=0
    fi
    
    new="$y.$m.$build"

    printf $new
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

set_dockerfile_version() {
    filepath="$1"
    version="$2"

    check_filepath $filepath
    check_version $version
    
    sed -i.bak -E "s/^(ARG IMAGE_VERSION=)($VERSION_PATTERN)/\1$version/" "$filepath"
    rm "$filepath.bak"

    printf $version
}
