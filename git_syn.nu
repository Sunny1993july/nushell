#!/usr/bin/env nu

cd ~/Desktop/Notes

let status = (git status --procelain | str trim)

if ($status | is-not-empty ) {
    git add .
    git commit - m $"Auto-commit: (date now | format date '%Y-%m-%d %H:%M:%S')"
    git push origin 
  }



