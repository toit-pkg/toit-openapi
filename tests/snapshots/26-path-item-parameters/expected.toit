import http
import net
import openapi-runtime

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

  /** Variant of $(list-items --shop --limit --tags --ids --x-filter) that returns the raw HTTP response. */
  list-items --raw/True --shop/string --limit/int?=null --tags/List?=null --ids/List?=null --x-filter/Map?=null -> http.Response:
    path := "/shops/{shop}/items"
    headers := http.Headers
    query-params := []
    cookie-params := []
    path = path.replace --all
        "{shop}"
        (openapi-runtime.encode-path-param "shop" shop)
    if (limit != null):
      query-params.add-all (openapi-runtime.encode-query-param "limit" limit)
    if (tags != null):
      query-params.add-all (openapi-runtime.encode-query-param "tags"
          tags
          --explode)
    if (ids != null):
      query-params.add-all (openapi-runtime.encode-query-param "ids" ids)
    if (x-filter != null):
      openapi-runtime.encode-header-param headers
          "X-Filter"
          x-filter
          --explode
    return api-client_.invoke-api --path=path
        --method="GET"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type=null

  /**
  - $limit: Overrides the parameter of the path item.
  - $tags: The default for query parameters is to explode lists.
  */
  list-items --shop/string --limit/int?=null --tags/List?=null --ids/List?=null --x-filter/Map?=null:
    list-items --raw
        --shop=shop
        --limit=limit
        --tags=tags
        --ids=ids
        --x-filter=x-filter
    return null


