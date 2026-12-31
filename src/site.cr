require "html"
require "kemal"
require "./config"

ERRORS = {
  404 => "nothing here!!",
  500 => "something broke, try again later",
}

def h(value) : String
  HTML.escape(value.to_s)
end

macro page(name, title)
  title = {{ title }}
  render "src/views/#{{{ name }}}.ecr", "src/views/layout.ecr"
end

before_all do |env|
  env.response.headers["X-Content-Type-Options"] = "nosniff"
  env.response.headers["Referrer-Policy"] = "same-origin"
  env.response.headers["Content-Security-Policy"] = "default-src 'self'; img-src 'self' data:; object-src 'none'; base-uri 'none'; frame-ancestors 'none'"
end

get "/" do
  page "index", "home"
end

get "/about" do
  page "about", "about"
end

get "/health" do |env|
  env.response.content_type = "text/plain"
  "ok"
end

{% for code in [404, 500] %}
  error {{ code }} do
    message = ERRORS[{{ code }}]
    page "error", {{ code }}
  end
{% end %}

Kemal.config.env = ENV["KEMAL_ENV"]? || "production"
Kemal.config.host_binding = Config::HOST
Kemal.config.port = Config::PORT
Kemal.config.public_folder = "./public"
Kemal.run
