# Run the Docker container interactively and remove it after exit
# docker run -it --rm my-ubuntu-image

$docker_image = "ubuntu-22"
$docker_tag = "latest"

docker run `
    -it `
    --mount "source=D:\Ubuntu,target=/workspace/home,type=bind" `
    "${docker_image}:${docker_tag}" `
    bash -ec "bash"