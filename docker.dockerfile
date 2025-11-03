# Step 1: Use an official Python base image
FROM python:3.9-slim

# Step 2: Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Step 3: Set working directory
WORKDIR /app

# Step 4: Install system dependencies
# Java is needed for Spark, curl/wget for troubleshooting, and build tools for NLTK
RUN apt-get update && apt-get install -y \
    openjdk-11-jdk \
    wget \
    curl \
    && apt-get clean

# Step 5: Copy requirement file and install Python dependencies
COPY requirements.txt /app/

RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Step 6: Download NLTK data (VADER lexicon)
RUN python -m nltk.downloader vader_lexicon

# Step 7: Copy Streamlit app code
COPY . /app

# Step 8: Expose Streamlit default port
EXPOSE 8501

# Step 9: Set environment variable for Spark
ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
ENV PATH=$JAVA_HOME/bin:$PATH

# Step 10: Run Streamlit
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
