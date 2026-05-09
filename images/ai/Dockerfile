FROM bcap/base:latest

RUN sudo pacman -S --noconfirm uv

RUN uv tool install jupyterlab

ENV PATH="/root/.local/bin:${PATH}"

RUN mkdir /home/user/notebook

WORKDIR /home/user/notebook

RUN uv init --vcs=none --no-readme && rm main.py
RUN uv add datasets evaluate transformers torch

COPY notebook.ipynb .

EXPOSE 8888

ENTRYPOINT [ "jupyter-lab", "--ip=0.0.0.0", "--no-browser", "--allow-root", "--NotebookApp.token=''" ]