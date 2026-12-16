#!/usr/bin/env ruby

require "open3"
require "tempfile"

def run!(*command)
  stdout, stderr, status = Open3.capture3(*command)
  abort(stderr.empty? ? "Command failed: #{command.join(" ")}" : stderr) unless status.success?
  stdout
end

Dir[File.join(__dir__, "..", "Formula", "*.rb")].sort.each do |path|
  formula = File.read(path)
  repo = formula[/^  homepage "https:\/\/github\.com\/([^\"]+)"/, 1]
  next unless repo

  tag = run!("gh", "release", "view", "--repo", repo, "--json", "tagName", "--jq", ".tagName").strip
  match = tag.match(/\Av?(\d+\.\d+\.\d+)\z/)
  next unless match

  latest = match[1]
  current = formula[/^  version "([^"]+)"/, 1]
  current ||= formula[%r{/tags/v([0-9.]+)\.tar\.gz}, 1]
  current ||= formula[%r{/download/v([0-9.]+)/}, 1]
  next unless current && Gem::Version.new(latest) > Gem::Version.new(current)

  changed = false
  formula.gsub!(/^([ \t]*)url "([^"]+)"\n\1sha256 "([^"]+)"/) do
    original = Regexp.last_match(0)
    indent, url, = Regexp.last_match.captures
    updated_url = url.sub(%r{/(download/)?v#{Regexp.escape(current)}(?=/|\.tar\.gz)}) { "/#{$1}v#{latest}" }
    next original if updated_url == url

    Tempfile.create("formula-download") do |archive|
      run!("curl", "-fsSL", updated_url, "-o", archive.path)
      sha = run!("shasum", "-a", "256", archive.path).split.first
      changed = true
      "#{indent}url \"#{updated_url}\"\n#{indent}sha256 \"#{sha}\""
    end
  end
  next unless changed

  if current
    formula.sub!(/^  version "#{Regexp.escape(current)}"$/, "  version \"#{latest}\"")
  else
    formula.sub!(/^(  license "[^"]+"\n)/, "\\1  version \"#{latest}\"\n")
  end
  File.write(path, formula)
  puts "Updated #{File.basename(path, ".rb")}: #{current} -> #{latest}"
end
