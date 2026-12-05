require "yaml"

root = File.expand_path("..", __dir__)
file = File.join(root, "SKILL.md")
parts = /\A---\n(.*?)\n---\n(.*)\z/m.match(File.read(file, encoding: "UTF-8"))
abort "Missing YAML frontmatter or body" if !parts || parts[2].strip.empty?

metadata = YAML.safe_load(parts[1])
name = metadata.fetch("name")
unless name.is_a?(String) && name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*-skill\z/) && name.length <= 64
  abort "Invalid skill name"
end

description = metadata["description"]
unless description.is_a?(String) && !description.strip.empty? && description.length <= 1024
  abort "Invalid description"
end

readme = File.join(root, "README.md")
abort "README title must match the skill name" unless File.open(readme, &:readline).strip == "# #{name}"

puts "Validated #{name}"
