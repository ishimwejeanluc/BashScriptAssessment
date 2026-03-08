#!/bin/bash

echo "Starting environment setup..."

# -----------------------------
# 1. Check directories
# -----------------------------
if [ -d logs ] && [ -d configs ] && [ -d scripts ]; then
    echo "All directories already exist. Skipping directory creation."
else
    echo "Checking directories..."

    for dir in logs configs scripts; do
        if [ ! -d "$dir" ]; then
            mkdir "$dir"
            echo "Created directory: $dir"
        fi
    done
fi


# -----------------------------
# 2. Check files
# -----------------------------
if [ -f logs/system.log ] && \
   [ -f configs/app.conf ] && \
   [ -f scripts/backup.sh ]; then
    echo "All files already exist. Skipping file creation."
else
    echo "Checking files..."

    if [ ! -f logs/system.log ]; then
        echo "System log initialized." > logs/system.log
        chmod 644 logs/system.log
        echo "Created logs/system.log with permissions "
    fi

    if [ ! -f configs/app.conf ]; then
        echo "configuration_key=value" > configs/app.conf
        chmod 444 configs/app.conf
        echo "Created configs/app.conf with permissions "
    fi

    if [ ! -f scripts/backup.sh ]; then
        printf "#!/bin/bash\necho 'Backup script running...'\n" > scripts/backup.sh
        chmod 755 scripts/backup.sh
        echo "Created scripts/backup.sh with permissions "
    fi
fi


# -----------------------------
# 3. Display results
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