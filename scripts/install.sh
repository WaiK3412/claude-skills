#!/bin/bash
# Run this inside any project to pull all skills

SKILLS_REPO="https://github.com/WaiK3412/claude-skills"
TARGET=".claude/skills"

echo "Setting up Claude skills..."
mkdir -p $TARGET

git clone --depth 1 $SKILLS_REPO /tmp/claude-skills
cp -r /tmp/claude-skills/webapp/* $TARGET/
rm -rf /tmp/claude-skills

echo "✅ Skills installed into $TARGET"
