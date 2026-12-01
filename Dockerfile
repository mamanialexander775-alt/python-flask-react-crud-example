FROM python:3.8-slim
WORKDIR /app
RUN pip install pipenv
COPY Pipfile Pipfile.lock ./
RUN pipenv install --system --deploy --ignore-pipfile
COPY . .
EXPOSE 4433
CMD ["python", "-m", "app"]
