# app/Dockerfile

# Use official Python base image
FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1

# Set the working directory inside the container
WORKDIR /app


# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt 

# Copy the current directory contents into the container
COPY . .


# Expose port 5002 for Flask
EXPOSE 5002

# Run the application
CMD ["python", "counter.py"]
