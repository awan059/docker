# Use the official Ubuntu image from Docker Hub
FROM ubuntu:latest

WORKDIR /workspace/home/

ARG USER_ID=1000
ARG REMOTE_USER=dev
ARG GROUP_ID=${USER_ID}

RUN groupadd -g ${GROUP_ID} ${REMOTE_USER}
RUN useradd -m -u ${USER_ID} -g ${GROUP_ID} -s /bin/bash ${REMOTE_USER}


# Update and install basic packages (optional)
RUN apt-get update && apt-get install -y \
        curl \
        vim \
        make \
        cmake \
        gcc \
        g++ \
        git

# Clean up temp files
RUN apt-get clean && \
        rm -rf /var/lib/apt/lists/*

# Set default command
CMD [ "bash" ]
