# log-archivel

# Project Idea by Roadmap.sh

https://roadmap.sh/projects/log-archive-tool


# 📦 Log Archive Tool

A simple and efficient Bash utility to compress and archive log files or directories on Linux systems. Designed for system administrators and DevOps engineers to automate log management in production environments.

---

## 🚀 Features

* 📁 Archive any log directory or file
* 🗜 Compress logs into `.tar.gz` format
* 🕒 Timestamped archive naming
* 📝 Maintains archive history logs
* ⚡ Lightweight and works on any Linux system
* 🔐 Safe validation for input paths

---

## 📂 Project Structure

```
log-archive
```

---

## ⚙️ Installation

### 1. Clone or Create the Script

```bash
nano log-archive
```

Paste the script and save.

---

### 2. Make it Executable

```bash
chmod +x log-archive
```

---

### 3. Move to Global Path

```bash
sudo mv log-archive /usr/local/bin/
```

---

### 4. Verify Installation

```bash
which log-archive
```

Expected output:

```
/usr/local/bin/log-archive
```

---

## 🧑‍💻 Usage

```bash
log-archive <log-directory>
```

### ✅ Example

```bash
log-archive /var/log
```

---

## 📦 Output

* Archives stored in:

```
~/log_archives/
```

* Example archive:

```
logs_archive_20240816_100648.tar.gz
```

* Log history file:

```
~/log_archives/archive_log.txt
```

---

## 📝 Example Log Entry

```
[2024-08-16 10:06:48] Archived /var/log -> logs_archive_20240816_100648.tar.gz
```

---

## ⚠️ Requirements

* Linux-based system
* Bash shell
* `tar` installed (default on most systems)

---

## 🏭 Using in Production

### ✅ 1. Run with Proper Permissions

Some log directories require root access:

```bash
sudo log-archive /var/log
```

---

### ✅ 2. Automate with Cron Jobs

Schedule automatic archiving (e.g., every day at midnight):

```bash
crontab -e
```

Add:

```bash
0 0 * * * /usr/local/bin/log-archive /var/log
```

---

### ✅ 3. Log Rotation Strategy

To avoid disk space issues:

* Combine with log rotation tools like `logrotate`
* Or periodically delete old archives:

```bash
find ~/log_archives -type f -mtime +7 -delete
```

---

### ✅ 4. Storage Best Practices

* Store archives on a separate disk or volume
* Consider mounting:

  * `/backup`
  * external storage
  * network storage

---

### ✅ 5. Backup to Cloud (Optional)

You can extend the script to upload archives to:

* AWS S3
* Google Cloud Storage
* Azure Blob Storage

---

### ✅ 6. Monitoring & Alerts

Enhance reliability by:

* Logging failures
* Sending alerts (email/Slack) on errors

---

## 🔧 Improvements (Future Enhancements)

* Support both files and directories
* Add compression level options
* Encrypt archives
* Upload to cloud storage automatically
* Add CLI flags (e.g., `--output`, `--retention`)

---

## 🐞 Troubleshooting

### Command not found

Ensure script is in PATH:

```bash
echo $PATH
```

---

### Permission denied

```bash
chmod +x /usr/local/bin/log-archive
```

---

### Directory does not exist

Make sure the path is valid:

```bash
ls /var/log
```

---

## 📜 License

MIT License – Free to use and modify.

---

## 👨‍💻 Author

Built as a practical DevOps utility for log management and automation.

