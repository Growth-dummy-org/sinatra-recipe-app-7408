# Ruby Sinatra recipe app (build variant 3)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-recipe-123"

ITEMS = []

get "/recipes" do
  ITEMS.join("\n")
end

post "/recipes" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
