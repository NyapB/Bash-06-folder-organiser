# 🏷 Folder Organiser

A Bash script that organises files of the same category in a folder into separate subfolders.

## 📌 Problem Statement

A bunch of disorganized files in a folder can make it difficult to find what you need. Arranging them into folders of the same category makes files easier to locate and manage.

## 🎯 Project Goals

• Sort files automatically into category subfolders
• Create category folders only when needed
• Avoid overwriting existing files when duplicate names occur
• Save time when tidying up cluttered folders

### 🛠 Tech Stack

• Bash
• Git & GitHub

## 🖥 Features

• Organises either a folder passed as an argument or the current folder by default
• Prints an error to stderr and exits with code 1 if the target folder does not exist
• Skips subdirectories and leaves existing subfolders untouched
• Renames collisions safely (photo(1).jpg, photo(2).jpg, notes(1)) instead of overwriting
• Prints each move and a final count of moved files

## 📂 Categories

Category Extensions
Images

- jpg, jpeg, png, gif, webp
Documents
- pdf, doc, docx, txt, xlsx, pptx
Audio
- mp3, wav, m4a
Video
- mp4, mkv, mov
Archives
- zip, rar, tar, gz
Other
- Files with no extension or any other extension

## ⚙ Installation & Setup

Clone the repository and make the script executable:
bash
git clone [https://github.com/NyapB/Bash-06-folder-organiser.git]
cd Bash-06-folder-organiser
chmod +x organise.sh
Use code with caution.

## 🚀 Usage

bash
./organise.sh [folder]
Use code with caution.
• Run ./organise.sh with no arguments to organise the current directory.
• Run ./organise.sh /path/to/folder to organise a specific directory.

## 📋 Example Output

```text
$ ./organise.sh ~/Downloads/test_folder
Organising /home/becks/Downloads/test_folder
Moved: My CV.PDF -> Documents/
Moved: photo.JPG -> Images/
Renamed & Moved: photo.JPG -> Images/photo(1).JPG
Moved: notes -> Other/
Moved: song.mp3 -> Audio/
Moved: clip.mp4 -> Video/
Moved: a.zip -> Archives/
Done: 7 files moved
Use code with caution.
```

## 📷 Screenshots

![Bash organise](<assets/images/Screenshot From 2026-10-28 17-50-17.png>)

## 🧠 Challenges Faced

• Sorting files by case-insensitive categories and grouping no-extension files under Other
• Splitting filenames and extensions properly so collisions rename to photo(1).jpg instead of overwriting
• Building and testing the script step by step and knowing where each block fits
• Fixing ShellCheck and Markdown linter warnings

## 📚 What I Learned

• Reading project briefs carefully to match exact folder names and exit codes
• Using case statements and Bash parameter expansion (${name%.*} and ${name##*.})
• Testing edge cases like file collisions, spaces in filenames, and missing folders

## Author

Nyap Becky Beri
[beribecky8@gmail.com]
Junior DEveloper
