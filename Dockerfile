FROM python:3.13

WORKDIR /app

RUN pip install pipenv 

COPY Pipfile Pipfile.lock ./

RUN pipenv install --system --deploy

COPY . .

CMD ["python", "main.py"]