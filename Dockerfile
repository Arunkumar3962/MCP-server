# Use official Python image
FROM python:3.13-slim

# Set working directory
WORKDIR /app

# Copy dependency file
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY . .

RUN useradd -U -u 1000 appuser && chown -R 1000:1000 /app
USER 1000

# Run the MCP Server
CMD ["python", "src/main.py"]