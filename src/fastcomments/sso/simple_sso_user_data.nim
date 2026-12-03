import std/json

type
  SimpleSSOUserData* = object
    userId*: string
    email*: string
    avatar*: string
    username*: string

proc newSimpleSSOUserData*(userId, email, avatar: string, username = ""): SimpleSSOUserData =
  ## Create a new SimpleSSOUserData instance. The server requires a username to authenticate the user.
  SimpleSSOUserData(
    userId: userId,
    email: email,
    avatar: avatar,
    username: username
  )

proc toJSON*(self: SimpleSSOUserData): string =
  ## Convert to JSON string
  let obj = %* {
    "avatar": self.avatar,
    "email": self.email,
    "id": self.userId
  }
  if self.username.len > 0:
    obj["username"] = %self.username
  result = $obj
