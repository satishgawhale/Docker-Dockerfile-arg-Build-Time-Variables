# ==============================================================================
# Practice D: Build-Time Variables (ARG)
# ==============================================================================
# Unlike ENV, an ARG is only available while the image is being built—it disappears once the container runs.
# Build using --build-arg to override the default version
# docker build --build-arg APP_VERSION=2.0 -t myimage:v4 .
# docker run -d --name mycontainer -p 8000:8000 -e APP_NAME="Production Web App" -e APP_ENV="staging" myimage:v4
# docker ps
# Visit http://localhost:8000
# docker stop mycontainer
# docker rm mycontainer
# docker rmi myimage:v4

FROM python:3.12-slim
ARG APP_VERSION=1.0
WORKDIR /app
COPY app.py .
ENV APP_NAME="My Docker Application"
ENV APP_ENV="production"
EXPOSE 8000
CMD ["python", "app.py"]