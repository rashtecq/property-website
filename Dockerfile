
#Using lightweight Nginx website
FROM nginx:alpine
#Remove default Nginx website
RUN rm -rf /usr/share/nginx/html/*
#Copy static website contents/files to Nginx directory
COPY . /usr/share/nginx/html
#Expose port 80
EXPOSE 80
#Start nginx
CMD ["nginx", "-g", "daemon off;"]
