import http
import net
import openapi-runtime
import .models as models
import encoding.json

class Api extends openapi-runtime.ApiBase:
  items-api_/ItemsApi? := null

  constructor --api-client/openapi-runtime.ApiClient:
    super api-client


  constructor network/net.Client --authentication/openapi-runtime.Authentication?=null:
    client := openapi-runtime.ApiClient network
        --base-path=""
        --authentication=authentication
    super client

  items-api -> ItemsApi:
    if (not items-api_):
      items-api_ = ItemsApi api-client
    return items-api_


class ItemsApi:
  api-client_/openapi-runtime.ApiClient := ?

  constructor client/openapi-runtime.ApiClient:
    api-client_ = client

  /** Variant of $(list-items --color --size --count) that returns the raw HTTP response. */
  list-items --raw/True --color/string?=null --size/any?=null --count/any?=null -> http.Response:
    path := "/items"
    headers := http.Headers
    query-params := []
    cookie-params := []
    if (color != null):
      query-params.add-all (openapi-runtime.encode-query-param "color" color)
    if (size != null):
      query-params.add-all (openapi-runtime.encode-query-param "size" size)
    if (count != null):
      query-params.add-all (openapi-runtime.encode-query-param "count"
          count
          --explode)
    return api-client_.invoke-api --path=path
        --method="GET"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type=null

  list-items --color/string?=null --size/any?=null --count/any?=null -> List:
    response := list-items --raw
        --color=color
        --size=size
        --count=count
    return (json.decode response.body.read-all).map: | it |
      models.Item.from-json it

  /** Variant of $(add-items body) that returns the raw HTTP response. */
  add-items --raw/True body/List -> http.Response:
    path := "/items"
    headers := http.Headers
    query-params := []
    cookie-params := []
    return api-client_.invoke-api --path=path
        --method="POST"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type="application/json"
        --body=json.encode (body.map: | it | it.to-json)

  add-items body/List:
    add-items --raw body
    return null


