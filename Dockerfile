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

# Run the MCP Server
CMD ["python", "src/main.py"]