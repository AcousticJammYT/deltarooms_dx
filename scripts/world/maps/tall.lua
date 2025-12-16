return {
  version = "1.10",
  luaversion = "5.1",
  tiledversion = "1.11.2",
  class = "",
  orientation = "orthogonal",
  renderorder = "right-down",
  width = 13,
  height = 19,
  tilewidth = 40,
  tileheight = 40,
  nextlayerid = 8,
  nextobjectid = 32,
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
      height = 19,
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
        0, 2, 1, 2, 1, 0, 0, 2, 1, 2, 1, 0, 0,
        0, 3, 4, 3, 4, 0, 0, 3, 4, 3, 4, 0, 0,
        0, 5, 6, 5, 6, 0, 0, 5, 6, 5, 6, 2, 0,
        0, 6, 5, 6, 5, 0, 0, 6, 5, 6, 5, 3, 0,
        0, 5, 6, 5, 6, 0, 0, 5, 6, 5, 6, 5, 0,
        0, 6, 5, 6, 5, 0, 0, 6, 5, 6, 5, 6, 0,
        0, 5, 6, 5, 6, 0, 0, 5, 6, 5, 6, 0, 0,
        0, 6, 5, 6, 5, 0, 0, 6, 5, 6, 5, 0, 0,
        0, 5, 5, 5, 5, 0, 0, 5, 5, 5, 5, 0, 0,
        0, 5, 5, 5, 5, 0, 0, 5, 5, 5, 5, 0, 0,
        0, 5, 6, 5, 6, 1, 1, 5, 6, 5, 6, 0, 0,
        0, 6, 5, 6, 5, 1, 1, 6, 5, 6, 5, 0, 0,
        0, 5, 6, 5, 6, 5, 6, 5, 6, 5, 6, 0, 0,
        0, 6, 5, 6, 5, 6, 5, 6, 5, 6, 5, 0, 0,
        0, 5, 6, 5, 6, 5, 6, 5, 6, 5, 6, 0, 0,
        0, 6, 5, 6, 5, 6, 5, 6, 5, 6, 5, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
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
          id = 3,
          name = "",
          type = "",
          shape = "rectangle",
          x = 440,
          y = 120,
          width = 40,
          height = 80,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 4,
          name = "",
          type = "",
          shape = "rectangle",
          x = 440,
          y = 280,
          width = 40,
          height = 80,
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
          y = 680,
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
          width = 400,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 14,
          name = "",
          type = "",
          shape = "rectangle",
          x = 440,
          y = 360,
          width = 40,
          height = 320,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 13,
          name = "",
          type = "",
          shape = "rectangle",
          x = 0,
          y = 360,
          width = 40,
          height = 320,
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
          y = 120,
          width = 80,
          height = 400,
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
          y = 200,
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
          x = 160,
          y = 120,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "down"
          }
        },
        {
          id = 12,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 280,
          y = 120,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "down"
          }
        },
        {
          id = 16,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 80,
          y = 640,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "up"
          }
        },
        {
          id = 17,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 360,
          y = 640,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "up"
          }
        },
        {
          id = 18,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 240,
          y = 640,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "up"
          }
        },
        {
          id = 19,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 280,
          y = 640,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "up"
          }
        },
        {
          id = 20,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 200,
          y = 640,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "up"
          }
        },
        {
          id = 21,
          name = "locker",
          type = "",
          shape = "rectangle",
          x = 160,
          y = 640,
          width = 40,
          height = 40,
          rotation = 0,
          visible = true,
          properties = {
            ["blue"] = true,
            ["dir"] = "up"
          }
        },
        {
          id = 22,
          name = "table",
          type = "",
          shape = "point",
          x = 240,
          y = 560,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {
            ["chance"] = 0.5,
            ["long"] = true
          }
        },
        {
          id = 23,
          name = "battery",
          type = "",
          shape = "point",
          x = 80,
          y = 280,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 24,
          name = "battery",
          type = "",
          shape = "point",
          x = 160,
          y = 480,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 25,
          name = "battery",
          type = "",
          shape = "point",
          x = 360,
          y = 400,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 26,
          name = "battery",
          type = "",
          shape = "point",
          x = 400,
          y = 200,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 27,
          name = "stick",
          type = "",
          shape = "point",
          x = 120,
          y = 360,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 28,
          name = "stick",
          type = "",
          shape = "point",
          x = 80,
          y = 480,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 29,
          name = "stick",
          type = "",
          shape = "point",
          x = 160,
          y = 600,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 30,
          name = "stick",
          type = "",
          shape = "point",
          x = 360,
          y = 520,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
        },
        {
          id = 31,
          name = "stick",
          type = "",
          shape = "point",
          x = 320,
          y = 280,
          width = 0,
          height = 0,
          rotation = 0,
          visible = true,
          properties = {}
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
