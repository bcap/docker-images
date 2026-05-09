FROM bcap/base-ai:latest

RUN sudo pacman -S --noconfirm nvidia-utils
RUN sudo pacman -S --noconfirm cuda
RUN sudo pacman -S --noconfirm opencl-nvidia

EXPOSE 8888

ENTRYPOINT [ "jupyter-lab", "--ip=0.0.0.0", "--no-browser", "--allow-root", "--NotebookApp.token=''" ]
