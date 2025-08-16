# Build the Docker image and tag it as 'my-ubuntu-image'
# docker build -t my-ubuntu-image .

$USER_ID = 1001
$GROUP_ID = 1002
# $USER_ID = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$docker_image = "ubuntu-22"
$docker_tag = "latest"

docker build `
    --build-arg USER_ID=$USER_ID `
    --build-arg GROUP_ID=$GROUP_ID `
    --build-arg REMOTE_USER=$env:USERNAME `
    -t $docker_image`:$docker_tag `
    -f build.dockerfile `
    .

exit 0