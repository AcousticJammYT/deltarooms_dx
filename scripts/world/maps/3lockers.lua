return {
  version = "1.10",
  luaversion = "5.1",
  tiledversion = "1.10.2",
  class = "",
  orientation = "orthogonal",
  renderorder = "right-down",
  width = 13,
  height = 10,
  tilewidth = 40,
  tileheight = 40,
  nextlayerid = 8,
  nextobjectid = 20,
  properties = {
    ["light"] = true
  },
  tilesets = {
    {
      name = "office",
      firstgid = 1,
      filename = "../tilesets/office.tsx"
    }
  },
  layers = {
    {
      type = "tilelayer",
      x = 0,
      y = 0,
      width = 13,
      height = 10,
      id = 1,
      name = "tiles",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      encoding = "lua",
      data = {
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 0,
        0, 3, 4, 3, 4, 3, 4, 3, 4, 3, 4, 3, 0,
        0, 5, 6, 5, 6, 5, 6, 5, 6, 5, 6, 5, 0,
        0, 6, 5, 6, 5, 6, 5, 6, 5, 6, 5, 6, 0,
        0, 5, 6, 5, 6, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 6, 5, 6, 5, 6, 5, 6, 5, 6, 5, 0, 0,
        0, 5, 6, 5, 6, 5, 6, 5, 6, 5, 6, 0, 0,
        0, 6, 5, 6, 5, 6, 5, 6, 5, 6, 5, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 5,
      name = "collision",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 4,
          name = "",
          type = "",
          shape = "rectangle",
          x = 440,
          y = 200,
          width = 40,
          height = 160,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 5,
          name = "",
          type = "",
          shape = "rectangle",
          x = 40,
          y = 360,
          width = 400,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 7,
          name = "",
          type = "",
          shape = "rectangle",
          x = 40,
          y = 80,
          width = 440,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 15,
          name = "",
          type = "",
          shape = "rectangle",
          x = 200,
          y = 200,
          width = 240,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {}
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 6,
      name = "objects",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {
        {
          id = 8,
          name = "door",
          type = "",
          shape = "rectangle",
          x = 480,
          y = 120,
          width = 40,
          height = 80,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 11,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 400,
          y = 240,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "left"
          }
        },
        {
          id = 13,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 400,
          y = 320,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "left"
          }
        },
        {
          id = 14,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 400,
          y = 280,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "left"
          }
        },
        {
          id = 16,
          name = "battery",
          type = "",
          shape = "point",
          x = 320,
          y = 320,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 17,
          name = "stick",
          type = "",
          shape = "point",
          x = 280,
          y = 280,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 18,
          name = "stick",
          type = "",
          shape = "point",
          x = 429.115,
          y = 177.624,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 19,
          name = "watcher",
          type = "",
          shape = "point",
          x = 510,
          y = 70,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {
            ["chance"] = 0.25
          }
        }
      }
    },
    {
      type = "objectgroup",
      draworder = "topdown",
      id = 4,
      name = "markers",
      class = "",
      visible = true,
      opacity = 1,
      offsetx = 0,
      offsety = 0,
      parallaxx = 1,
      parallaxy = 1,
      properties = {},
      objects = {}
    }
  }
}
