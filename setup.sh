#!/bin/bash

echo "Starting environment setup..."

# -----------------------------
# 1. Create directories
# -----------------------------
for dir in logs configs scripts; do
    if [ -d "$dir" ]; then
        echo "Directory already exists: $dir"
    else
        mkdir "$dir"
        echo "Created directory: $dir"
    fi
done

# -----------------------------
# 2. Create files with content
# -----------------------------
echo "System log initialized." > logs/system.log
echo "configuration_key=value" > configs/app.conf
printf "#!/bin/bash\necho 'Backup script running...'\n" > scripts/backup.sh

echo "Files created/updated with sample content."

# -----------------------------
# 3. Set permissions
# -----------------------------
chmod 644 logs/system.log
chmod 444 configs/app.conf
chmod 755 scripts/backup.sh

# 

# -----------------------------
# 5. Display results
# -----------------------------
echo -e "\nDirectory structure:"
if command -v tree &> /dev/null; then
    tree .
else
    ls -R
fi

echo -e "\nPermissions Overview:"
ls -lR logs configs scripts

echo -e "\nEnvironment setup complete!"