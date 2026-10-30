# Full Page Screenshot API – Ruby example (stdlib only)
# Usage: CAPTUREKIT_API_KEY=your-key ruby full_page.rb
require "json"
require "net/http"
require "uri"

def call(method, url, body = nil)
  uri = URI(url)
  klass = { "GET" => Net::HTTP::Get, "POST" => Net::HTTP::Post, "PUT" => Net::HTTP::Put, "PATCH" => Net::HTTP::Patch }[method]
  req = klass.new(uri)
  req["x-api-key"] = ENV.fetch("CAPTUREKIT_API_KEY")
  if body
    req["Content-Type"] = "application/json"
    req.body = body
  end
  res = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) { |http| http.request(req) }
  abort "HTTP #{res.code}: #{res.body}" unless res.is_a?(Net::HTTPSuccess)
  res.body
end

uri = URI("https://api.capturekit.dev/v1/capture")
uri.query = URI.encode_www_form('url' => 'https://github.com/seaweedfs/seaweedfs', 'format' => 'png', 'full_page' => 'true', 'full_page_scroll' => 'true')
response = call("GET", uri.to_s)

File.binwrite("full-page.png", response)
puts "Saved full-page.png"
