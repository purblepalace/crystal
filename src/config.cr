module Config
  def self.load(path = ".env")
    return unless File.exists?(path)
    File.each_line(path) do |line|
      line = line.strip
      next if line.empty? || line.starts_with?('#')
      key, sep, value = line.partition('=')
      next if sep.empty?
      ENV[key.strip] ||= value.strip
    end
  end

  load

  HOST = ENV["HOST"]? || "127.0.0.1"
  PORT = (ENV["PORT"]? || "3000").to_i
  NAME = ENV["SITE_NAME"]? || "my site"
end
