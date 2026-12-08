#!/usr/bin/env bash

src_dir="$(dirname "$(readlink -f "$0")")"

for a in "$@";
do
	if [ "$a" = "-f" ];
	then
		url=$(bingimage)
		curl -s "$url" > "$src_dir/temp.jpg"
		cp "$src_dir/temp.jpg" "$src_dir/copy.jpg"
		easyrice "$src_dir/copy.jpg" "$src_dir/temp.jpg"
		wal -c
		wal --saturate 1.0 -i "$src_dir/temp.jpg"
		exit 0
	fi
done
wal -c
wal --saturate 1.0 -e -i "$src_dir/temp.jpg"
