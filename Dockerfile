# Use a lightweight Linux base (Alpine)
FROM alpine:latest

# Install bash (Alpine uses 'sh' by default)
RUN apk add --no-cache bash

# Create a working directory inside the container
WORKDIR /app

# Copy your script and data file into the container
COPY payment_process.sh .
COPY payment_data.csv .

# Make sure the script is executable
RUN chmod +x payment_process.sh

# Tell the container to run your script when it starts
ENTRYPOINT ["./payment_process.sh"]