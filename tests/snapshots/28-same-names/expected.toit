import http
import net
import openapi-runtime

class Api extends openapi-runtime.ApiBase:
  pets-api_/PetsApi? := null
  default-api_/DefaultApi? := null

  constructor --api-client/openapi-runtime.ApiClient:
    super api-client


  constructor network/net.Client --authentication/openapi-runtime.Authentication?=null:
    client := openapi-runtime.ApiClient network
        --base-path=""
        --authentication=authentication
    super client

  pets-api -> PetsApi:
    if (not pets-api_):
      pets-api_ = PetsApi api-client
    return pets-api_

  default-api -> DefaultApi:
    if (not default-api_):
      default-api_ = DefaultApi api-client
    return default-api_


/** Everything about pets. */
class PetsApi:
  api-client_/openapi-runtime.ApiClient := ?

  constructor client/openapi-runtime.ApiClient:
    api-client_ = client

  /** Variant of $(get-pets) that returns the raw HTTP response. */
  get-pets --raw/True -> http.Response:
    path := "/pets"
    headers := http.Headers
    query-params := []
    cookie-params := []
    return api-client_.invoke-api --path=path
        --method="GET"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type=null

  get-pets:
    get-pets --raw
    return null

  /** Variant of $(get-pets-2) that returns the raw HTTP response. */
  get-pets-2 --raw/True -> http.Response:
    path := "/pets"
    headers := http.Headers
    query-params := []
    cookie-params := []
    return api-client_.invoke-api --path=path
        --method="POST"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type=null

  get-pets-2:
    get-pets-2 --raw
    return null


class DefaultApi:
  api-client_/openapi-runtime.ApiClient := ?

  constructor client/openapi-runtime.ApiClient:
    api-client_ = client

  /** Variant of $(a-b-get) that returns the raw HTTP response. */
  a-b-get --raw/True -> http.Response:
    path := "/a-b"
    headers := http.Headers
    query-params := []
    cookie-params := []
    return api-client_.invoke-api --path=path
        --method="GET"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type=null

  a-b-get:
    a-b-get --raw
    return null

  /** Variant of $(a-b-get-2) that returns the raw HTTP response. */
  a-b-get-2 --raw/True -> http.Response:
    path := "/a/b"
    headers := http.Headers
    query-params := []
    cookie-params := []
    return api-client_.invoke-api --path=path
        --method="GET"
        --query-params=query-params
        --header-params=headers
        --form-params={:}
        --content-type=null

  a-b-get-2:
    a-b-get-2 --raw
    return null


