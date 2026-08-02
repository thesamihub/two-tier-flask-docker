# STAGE 1
# Use an official Python runtime as the base image
FROM python:3.9-slim AS builder

# Set the working directory in the container
WORKDIR /app

# install required packages for system
RUN apt-get update \
    && apt-get install -y gcc default-libmysqlclient-dev pkg-config \

# Copy the requirements file into the container
COPY requirements.txt .

# Install app dependencies
RUN pip install mysqlclient
RUN pip install --no-cache-dir -r requirements.txt




# STAGE 2
FROM python:3.9-slim

WORKDIR /app

COPY --from=builder /usr/local/lib/

COPY . .

# Specify the command to run your application
CMD ["python", "app.py"]

