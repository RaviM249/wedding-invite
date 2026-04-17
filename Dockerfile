FROM nginx:alpine

# Copy the wedding invitation HTML file to nginx html directory
COPY wedding-invitation.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]