mod_name="Bootstrapper"
version=0.2

self.interactable = false

--url for the script you want to run
scripturl = ''

--url for the mesh you want to use for the script
meshurl = ''

function onScriptingButtonDown(index, color)
  if index == 9 then
    self.interactable = true
  elseif index == 8 then
    if self.interactable == true then
      self.reload()
    end
  end
end

function onLoad()
  spawnfromurl()
end

function spawnfromurl()
  url = scripturl
  WebRequest.get(url, function(a) bootstrap(a.text) end)
end

function bootstrap(luafile)
  spawnObjectJSON({
    json = [[{
        "Name": "Custom_Model",
        "Transform": {
            "posX": 0,
            "posY": 3,
            "posZ": 0,
            "rotX": 0,
            "rotY": 0,
            "rotZ": 0,
            "scaleX": 0.5,
            "scaleY": 0.5,
            "scaleZ": 0.5
        },
        "CustomMesh": {
          "MeshURL": "]]..meshurl..[[",
          "DiffuseURL": "",
          "NormalURL": "",
          "ColliderURL": "]]..meshurl..[[",
          "Convex": true,
          "MaterialIndex": 2,
          "TypeIndex": 1,
          "CustomShader": {
            "SpecularColor": {
              "r": 0.000000000,
              "g": 0.000000000,
              "b": 0.000000000
            },
            "SpecularIntensity": 2.0,
            "SpecularSharpness": 3.83333325,
            "FresnelStrength": 0.0
          },
          "CastShadows": true
        },
        "LuaScript": "]]..escapestring(luafile)..[[",
        "LuaScriptState": ""
      }]]
    })

end

function escapestring(badtext)
  local goodtext = badtext:gsub('"', '\\\"')
  return goodtext
end
