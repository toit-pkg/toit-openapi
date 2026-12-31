import core

class Item:
  name/core.string?

  constructor --.name/core.string?=null:


  constructor.from-json data/core.Map:
    name = data.get "name"

  to-json -> core.Map:
    result := {:}
    if (name != null):
      result["name"] = name
    return result


