# Step 1: Rebuild the Docker image
podman build -t wedding-invitation .

# Step 2: Stop and remove the old container
podman rm -f wedding-site

# Step 3: Run the new container
podman run -d -p 8080:80 --name wedding-site wedding-invitation


# Wedding Invitation Website

A mobile-friendly wedding invitation website.

## Project Structure

- `index.html` - Main HTML file
- `styles.css` - Mobile-first responsive CSS
- `script.js` - JavaScript for interactions
- `Dockerfile` - Container configuration

## Features

- Mobile-first responsive design
- Clean and minimal structure
- Ready for customization
- Containerized with Podman/Docker support

## Usage

### Option 1: Direct Browser Access
Open `index.html` in a web browser to view the website.

### Option 2: Run with Podman

1. **Build the container image:**
   ```bash
   podman build -t wedding-card .
   ```

2. **Run the container:**
   ```bash
   podman run -d -p 8080:80 --name wedding-invitation wedding-card
   ```

3. **Access the website:**
   Open your browser and navigate to: `http://localhost:8080`

4. **Stop the container:**
   ```bash
   podman stop wedding-invitation
   ```

5. **Remove the container:**
   ```bash
   podman rm wedding-invitation
   ```

6. **Remove the image (optional):**
   ```bash
   podman rmi wedding-card
   ```

### Podman Commands Reference

- **View running containers:** `podman ps`
- **View all containers:** `podman ps -a`
- **View logs:** `podman logs wedding-invitation`
- **Restart container:** `podman restart wedding-invitation`