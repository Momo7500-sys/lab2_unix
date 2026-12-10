#!/bin/sh


SHARED_DIR="/shared"

LOCK_FILE="$SHARED_DIR/.lock"


CONTAINER_ID=$(hostname)

COUNTER=0


while true; do
    
    CREATED_FILE=$(
        flock -x 200

      
        i=1
        TARGET=""
        while [ "$i" -le 999 ]; do
            # Форматируем число в 3 цифры (например: 1 -> 001)
            NAME=$(printf "%03d" "$i")
            if [ ! -e "$SHARED_DIR/$NAME" ]; then
                TARGET="$NAME"
                break
            fi
            i=$((i + 1))
        done

       
        if [ -n "$TARGET" ]; then
            COUNTER=$((COUNTER + 1))
            printf "%s %d\n" "$CONTAINER_ID" "$COUNTER" > "$SHARED_DIR/$TARGET"
            echo "$TARGET"
        fi
    ) 200>"$LOCK_FILE"

  
    if [ -z "$CREATED_FILE" ]; then
        break
    fi

    
    sleep 1

  
    (
        flock -x 200
        rm -f "$SHARED_DIR/$CREATED_FILE"
    ) 200>"$LOCK_FILE"

    
    sleep 1
done
