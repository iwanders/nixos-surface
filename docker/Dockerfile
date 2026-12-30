FROM nixos/nix:latest
RUN echo "experimental-features = nix-command flakes" >> /etc/nix/nix.conf
RUN nix-env -iA nixpkgs.bashInteractive nixpkgs.bash-completion


# Make user 1000 such that permissions are nice.

ARG USER=ivor
ARG UID=1000
ARG GID=1000

RUN echo "${USER}:x:${GID}:" >> /etc/group && \
    echo "${USER}:x:${UID}:${GID}::/home/${USER}:/bin/sh" >> /etc/passwd && \
    mkdir -p /home/${USER} && \
    chown -R ${UID}:${GID} /home/${USER}

RUN chown -R ${UID}:${GID} /nix

USER ${USER}
WORKDIR /home/${USER}
ENV HOME=/home/${USER}
ENV USER=${USER}

# Then install the bash completions and bashrc.


RUN nix profile add nixpkgs#bashInteractive nixpkgs#bash-completion
RUN echo "source ~/.nix-profile/etc/profile.d/bash_completion.sh" >> ~/.bashrc && \
    echo "alias ls='ls --color=auto'" >> ~/.bashrc
ENV PS1='\u@\h:\[\033[01;34m\]\w\[\033[00m\]\$ '
CMD ["sleep", "infinity"]
