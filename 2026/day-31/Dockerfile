
# 1. Create a small static HTML file (`index.html`) with any content
# 2. Write a Dockerfile that:
#    - Uses `nginx:alpine` as base
#    - Copies your `index.html` to the Nginx web directory
# 3. Build and tag it `my-website:v1`
# 4. Run it with port mapping and access it in your browser


FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

