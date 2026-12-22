sum_list=()

for i in $(ls -tr --time=birth); do
    md5sum_res=$(md5sum $i)
    sum=$(echo $md5sum_res | cut -d ' ' -f 1)
    filename=$(echo $md5sum_res | cut -d ' ' -f 2)

    if [[ " ${sum_list[@]} " =~ " ${sum} " ]]; then
        echo "[removed] $filename"
        rm "./$filename"
        continue
    fi

    sum_list+=($sum)
done

echo "all duplicates removed"
exit 0