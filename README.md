# Managing Docker Environment Variables

## Lab 6: Managing Docker Environment Variables Across Build and Runtime

### 1. Clone the Application Code

```bash
git clone https://github.com/omarkarem/ivolve-lab6.git
cd ivolve-lab6
```

### 2. Write Dockerfile

Create a basic `Dockerfile` for the Python Flask application:
- Use python image
- Install flask
- Expose port 8080
- Run python command on `app.py`

```dockerfile
FROM python:3.12
RUN pip install flask
WORKDIR /app
COPY . .
EXPOSE 8080
CMD ["python", "app.py"]
```
![Dockerfile](screenshots/dockerfile%20.png)

### 3. Build Docker Image

Build the image from the Dockerfile.

```bash
docker build -t flask-app .
```
![Build Image](screenshots/image%20build.png)

### 4. Run Containers with Environment Variables

We need to set the `APP_MODE` and `APP_REGION` environment variables in three different ways.

#### i. Variables in the command line
Run the first container setting `APP_MODE=development` and `APP_REGION=us-east` directly in the `docker run` command.

```bash
docker run -d -p 8081:8080 -e APP_MODE=development -e APP_REGION=us-east --name container1 flask-app
```
![Run Variables in Command Line](screenshots/run%20(variables%20in%20command%20line).png)

#### ii. Variables in a separate file
Create a file named `.env` containing:
```env
APP_MODE=staging
APP_REGION=us-west
```
Run the second container passing this file using `--env-file`.

```bash
docker run -d -p 8082:8080 --env-file .env --name flaskapp flask-app
```
![Run with .env](screenshots/run%20(.env).png)

#### iii. Variables in the Dockerfile
Modify your `Dockerfile` to include the environment variables directly for `production` and `canada-west`.

```dockerfile
FROM python:3.9-slim
RUN pip install flask
WORKDIR /app
COPY . .
ENV APP_MODE=production
ENV APP_REGION=canada-west
EXPOSE 8080
CMD ["python", "app.py"]
```
![Dockerfile with ENV](screenshots/dockerfile%20with%20env.png)

Build the new image and run the third container (no need to pass the variables during runtime, they are baked into the image).

```bash
docker build -t flask-prod .
docker run -d -p 8083:8080 --name container3 flask-app-prod
```
