FROM python:3.11.18-slim

ENV PYTHONHASHSEED=42 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN apt-get update \
 && apt-get install -y --no-install-recommends libgomp1 \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /project
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY notebooks/ notebooks/
RUN mkdir -p data results

EXPOSE 8888

CMD ["jupyter", "nbconvert", "--to", "notebook", "--execute", "notebooks/student_grades.ipynb", \
     "--output-dir", "results", "--ExecutePreprocessor.timeout=-1"]
