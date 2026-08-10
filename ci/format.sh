#!/bin/bash

modified_state() {
	git status | grep "modified"
}

# Checks if you have unfinished work in the repo
if ! [[ -z $(modified_state) ]]; then
  echo "Must have a clean git repo state"
  exit 1
fi

# Apply clang-format
declare -a files=("src/" "include/" "tests/")
find "${files[@]}" -type f \( -name "*.cpp" -o -name "*.h" \) | \
	xargs clang-format -i

# Use git diff to find formatting differences

bad_format_files=$(modified_state)

if ! [[ -z $bad_format_files ]]; then
	echo -e "The following files have formatting issues:\n";

	for file in $bad_format_files; do
		# Bug fix for file named "modified:"
		if [[ $file == "modified:" ]]; then
			continue
		fi

		echo "File: $file"
		git diff $file
		echo -e "\n-------------------------------------------\n"
	done

	echo -e "Use 'git restore' to discard formatting changes"
	exit 1

else
	echo "All Passed - Good Formattting"
	exit 0
fi
