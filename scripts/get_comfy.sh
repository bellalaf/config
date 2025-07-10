#!/bin/bash

git checkout main
git pull
# delete all merged branches sitting on local
git branch --merged | egrep -v "(^\*|master|main)" | xargs git branch -d

while getopts "hn:d:" option; do
    case $option in
        h) # display Help
            echo "-n new branch, -d prefix for branches to delete, -p set up python virtual env"
            exit;;
        n) # Enter a new branch name
            branch_name=$OPTARG
            if ! [[ "$branch_name" =~ ^[A-Za-z]+-[0-9]+/[A-Za-z0-9-]+$ ]]; then
                echo "Poorly formed branch name - $branch_name is invalid"
                break 1
            fi
            git checkout -b "$branch_name";;
        d) # Prefixed local git branches to delete
            prefix_name=$OPTARG
            git branch --list "$prefix_name*" | xargs -r git branch -d;;
	p) # python virtualenv
	    virtualenv venv
	    source venv/bin/activate;;
    esac
done

echo "Happy coding :)"
