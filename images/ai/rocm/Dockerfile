FROM bcap/base-ai:latest

RUN sudo pacman -S --noconfirm rocm-hip-sdk
RUN sudo pacman -S --noconfirm rocm-opencl-sdk

EXPOSE 8888

ENTRYPOINT [ "jupyter-lab", "--ip=0.0.0.0", "--no-browser", "--allow-root", "--NotebookApp.token=''" ]
