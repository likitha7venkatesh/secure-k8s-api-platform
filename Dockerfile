FROM python:3.12-slim

# Create a non-root user and group
RUN groupadd -r appgroup && useradd -r -g appgroup appuser

WORKDIR /app
COPY app.py .

# Switch from root to the non-root user
USER appuser

EXPOSE 8080
CMD ["python", "app.py"]
