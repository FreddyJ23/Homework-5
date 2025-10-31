# STEP 1: Use the base image you already built
FROM agrigorev/zoomcamp-model:2025

# Set the working directory
WORKDIR /code

ENV PATH="/code/.venv/bin:$PATH"

# --- Dependency Installation using UV ---

# STEP 2: Copy necessary files first to leverage Docker cache
# Copy the project configuration and the lock file.
COPY "pyproject.toml" "uv.lock" ./

# Since 'uv' is a modern installer, it might not be installed by default
# in the older base image. We must install it first.
# We'll use pip from the base image to install uv itself.

RUN pip install --no-cache-dir uv

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        # Add any other required Debian packages here (e.g., libpq-dev for psycopg2, etc.)
    && rm -rf /var/lib/apt/lists/*
# STEP 3: Install dependencies directly from the lock file using uv
# This ensures deterministic builds matching your local environment.
# The --system flag installs into the system-wide site-packages inside the container.
RUN uv sync --locked

# --- Application Files ---

# STEP 4: Copy your FastAPI script
COPY predict.py .

# STEP 5: Define the port your application listens on
EXPOSE 8000

# STEP 6: Run the script with uvicorn
# Replace "predict:app" with your actual Uvicorn target (i.e., <file>:<FastAPI_object_name>)
ENTRYPOINT ["uvicorn", "predict:app", "--host", "0.0.0.0", "--port", "8000"]