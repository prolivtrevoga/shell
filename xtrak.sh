#!/bin/bash -x

name=$1
archive=$(echo $name | sed "s/\.apk/\.zip/")
folder=$(echo $name | sed "s/\.apk//")
destination="$folder"_images

cp $name "$name".bak
mkdir "$destination"
mv $name $archive
unzip -q $archive -d $folder

for i in $(ls "$folder"/res/); do
    is_drawable=$(echo "$i" | grep -E "^drawable")
    is_mipmap=$(echo "$i" | grep -E "^mipmap")

    if [[ -n "$is_drawable" || -n "$is_mipmap" ]]; then
        cp -r "$folder"/res/$i/* "$destination"
    fi
done

if [ -d $destination ]; then
    rm -r $folder
    mv "$name".bak $name
    rm $archive
else
    echo "drawable и res не найдено"
fi