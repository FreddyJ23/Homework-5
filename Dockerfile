# Use the custom image that already includes your model file
FROM agrigorev/zoomcamp-model:2025

# Copy the uv binary tools
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set working directory
WORKDIR /code

# Set up Python virtual environment path
ENV PATH="/code/.venv/bin:$PATH"
ENV UV_NO_BUILD_ISOLATION=1

# Copy dependency files
COPY "pyproject.toml" "uv.lock" ".python-version" ./

# Install dependencies (using uv)
RUN uv sync

# Copy your FastAPI app
COPY "predict.py" ./

# Expose the FastAPI port
EXPOSE 8000

# Run FastAPI with uvicorn
ENTRYPOINT ["uvicorn", "predict:app", "--host", "0.0.0.0", "--port", "8000"]
