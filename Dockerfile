FROM continuumio/miniconda3

WORKDIR /app

COPY environment.yml /app/environment.yml

RUN conda env create -f /app/environment.yml

COPY . /app

RUN echo "source activate strokerehabilitation" > ~/.bashrc
ENV PATH=/opt/conda/envs/strokerehabilitation/bin:$PATH

EXPOSE 8888

CMD ["conda", "run", "-n", "strokerehabilitation", "jupyter", "lab", "--ip='*'", "--port=8888", "--no-browser", "--allow-root"]