FROM python:3.9-slim

# Establish a working directory
WORKDIR /app

# Copy requirements.txt into working directory
COPY requirements.txt .

# Install requirements, --no-cache-dir to keep image small
RUN pip install --no-cache-dir -r requirements.txt

# Copy service into working directory
COPY service/ ./service/

# Create non-root user (theia) & change /app ownership
RUN useradd --uid 1000 theia && \
    chown -R theia /app

# Switch to user theia
USER theia

# Expose port 8080
EXPOSE 8080

# Run service
CMD ["gunicorn", "--bind=0.0.0.0:8080", "--log-level=info", "service:app"]