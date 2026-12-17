# Publishes the skills in _agent-skills/<name>/SKILL.md as an Agent Skills
# discovery index (https://github.com/cloudflare/agent-skills-discovery-rfc, v0.2.0):
#   /.well-known/agent-skills/index.json
#   /.well-known/agent-skills/<name>/SKILL.md
# The SHA-256 digest is computed at build time, so it always matches the file.
require "digest"
require "fileutils"
require "json"
require "yaml"

Jekyll::Hooks.register :site, :post_write do |site|
  skills = Dir.glob(File.join(site.source, "_agent-skills", "*", "SKILL.md")).sort.map do |path|
    raw = File.read(path)
    meta = raw[/\A---\s*\n(.*?)\n---\s*\n/m, 1]
    data = meta ? YAML.safe_load(meta) : nil
    unless data.is_a?(Hash) && data["name"] && data["description"]
      Jekyll.logger.warn "Agent skills:", "#{path} needs name and description front matter"
      next
    end

    name = data["name"]
    target = File.join(site.dest, ".well-known", "agent-skills", name, "SKILL.md")
    FileUtils.mkdir_p(File.dirname(target))
    File.binwrite(target, raw)

    {
      "name" => name,
      "type" => "skill-md",
      "description" => data["description"],
      "url" => "/.well-known/agent-skills/#{name}/SKILL.md",
      "digest" => "sha256:#{Digest::SHA256.hexdigest(raw)}"
    }
  end.compact

  index = {
    "$schema" => "https://schemas.agentskills.io/discovery/0.2.0/schema.json",
    "skills" => skills
  }
  File.write(File.join(site.dest, ".well-known", "agent-skills", "index.json"), JSON.pretty_generate(index) + "\n")
end
