#!/usr/bin/env ruby
# frozen_string_literal: true

require 'open3'
require 'uri'
require 'yaml'

Dir.chdir(File.expand_path('..', __dir__))

files, status = Open3.capture2('git', 'ls-files', '-z')
abort 'Could not list tracked skill files' unless status.success?

def table_cell(text)
  text.gsub(/[\\|`]/) { |character| "\\#{character}" }
end

paths = files.split("\0").select { |path| File.basename(path) == 'SKILL.md' }.sort
stable, experimental = paths.partition { |path| !path.start_with?('testing/') }

def skill_row(path)
  frontmatter = File.read(path, encoding: 'bom|utf-8').match(/\A---\r?\n(.*?)^(?:---|\.\.\.)\r?$/m)
  abort "#{path}: missing YAML frontmatter" unless frontmatter

  skill = YAML.safe_load(frontmatter[1])
  name = skill.fetch('name')
  description = skill.fetch('description').split.join(' ').split(/(?<=[.!?])\s+/, 2).first
  abort "#{path}: expected a name and a description" if name.strip.empty? || description.nil?

  link = URI::DEFAULT_PARSER.escape(path, /[^a-zA-Z0-9._~\/-]/)
  "| [#{table_cell(name)}](#{link}) | #{table_cell(description)} |"
end

readme = 'README.md'
original = File.binread(readme).force_encoding(Encoding::UTF_8)
start_marker = '<!-- skills:start -->'
end_marker = '<!-- skills:end -->'
section = /^#{Regexp.escape(start_marker)}\r?\n.*?^#{Regexp.escape(end_marker)}\r?$/m
abort 'README.md: expected one skill table between the markers' unless original.scan(section).length == 1

newline = original.include?("\r\n") ? "\r\n" : "\n"
table = [start_marker]
{ 'Stable' => stable, 'Experimental' => experimental }.each do |heading, paths|
  table.concat(['', "### #{heading}", '', '| Skill | Description |', '| --- | --- |'])
  table.concat(paths.map { |path| skill_row(path) })
end
table.concat(['', end_marker])
updated = original.sub(section) { table.join(newline) }
File.binwrite(readme, updated) if updated != original
