# FileVault

Share files with just an ID. Upload a file, get a short unique ID, and send it to whoever needs the file. No accounts, no links to manage, and every upload is deleted automatically after 15 minutes.

**Live demo:** [http://56.228.91.213:8080](http://56.228.91.213:8080), deployed on AWS EC2

![FileVault home page](docs/screenshots/home.png)

## Features

- **No sign-up.** Upload and download without creating an account.
- **Any file type.** PDFs, images, videos, archives and documents up to 100 MB, stored as-is.
- **Private, random IDs.** Each upload gets a random 16-character ID that cannot be guessed from other IDs.
- **Original filenames.** Files download with the name they were uploaded with.
- **Automatic expiry.** Files and their records are removed 15 minutes after upload.
- **Drag and drop.** Drop a file onto the upload page or browse for one, with a name and size preview.
- **One-click copy.** Copy the ID straight from the success screen, with a live countdown to expiry.
- **Clear feedback.** Helpful messages for missing files, oversized uploads and unknown or expired IDs.
- **Responsive.** Designed for both desktop and mobile.

## Screenshots

### Upload a file

Choose a file or drag it onto the page. The selected file's name and size are shown before uploading.

![Upload page](docs/screenshots/upload.png)

### Get your ID

After uploading, the ID is shown once with a copy button and a countdown until the file is deleted.

![Upload success with file ID](docs/screenshots/upload-success.png)

### Download with the ID

Enter the ID and the download starts immediately. Unknown or expired IDs show a clear error.

![Download page](docs/screenshots/download.png)

### Mobile

![Mobile views](docs/screenshots/mobile.png)

## How It Works

1. **Upload.** The file is saved to the server and a record is stored in MongoDB with a randomly generated ID.
2. **Share.** The ID is shown to the uploader, who sends it to anyone who needs the file.
3. **Download.** Entering the ID looks up the record and sends the file with its original name.
4. **Expire.** A MongoDB TTL index removes the record after 15 minutes, and a background job deletes the file from disk.

## Tech Stack

| Layer        | Technology                  |
|--------------|-----------------------------|
| Server       | Node.js, Express 5          |
| Database     | MongoDB with Mongoose       |
| Views        | EJS (server-side rendering) |
| File uploads | Multer                      |
| Hosting      | AWS EC2                     |

## Getting Started

**Prerequisites:** Node.js 20+ and a running MongoDB instance.

```bash
git clone https://github.com/HumayunSaghir/FileVault.git
cd FileVault
npm install
```

Create a `.env` file in the project root:

```
MONGO_URL=mongodb://127.0.0.1:27017/filevault
PORT=8000
```

Start the server:

```bash
npm run dev     # development, with auto-reload
npm start       # production
```

Then open [http://localhost:8000](http://localhost:8000).

| Variable    | Required | Description                                 |
|-------------|----------|---------------------------------------------|
| `MONGO_URL` | Yes      | MongoDB connection string                   |
| `PORT`      | No       | Port the server listens on (default `8000`) |

## Routes

| Method | Path        | Description                          |
|--------|-------------|--------------------------------------|
| GET    | `/`         | Home page (shows the ID after upload)|
| GET    | `/upload`   | Upload form                          |
| POST   | `/upload`   | Upload a file                        |
| GET    | `/download` | Download form                        |
| POST   | `/download` | Look up an ID and download the file  |

## Run with Docker

The image is on Docker Hub: [humayunsaghir/filevault](https://hub.docker.com/r/humayunsaghir/filevault) (Intel/AMD and ARM).

```bash
docker compose up -d          # FileVault + its own MongoDB
```

Then open http://localhost:8000. Uploaded files and the database are kept in Docker volumes; `docker compose down -v` removes them.

To run only the app against an existing database:

```bash
docker run -p 8000:8000 -e MONGO_URL="mongodb://<host>:27017/filevault" humayunsaghir/filevault
```

## Project Structure

```
FileVault/
├── app.js              Entry point
├── cleanup.js          Deletes expired files from disk
├── connection.js       MongoDB connection
├── controllers/        Upload and download handlers
├── middlewares/        Request logger
├── models/             File schema with random IDs and a 15-minute TTL
├── routes/             Routes and upload configuration
├── views/              EJS pages and shared partials
└── uploads/            Uploaded files (not tracked in git)
```

## Author

**Humayun Saghir**
- GitHub: [@HumayunSaghir](https://github.com/HumayunSaghir)
- Email: hr32967262@gmail.com
