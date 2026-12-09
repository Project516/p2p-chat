# p2p chat

Simple peer to peer chat written in go.

## Requirements

* go (version in `go.mod`)

## Usage

Run `go run . listen localhost:5555` to start a server. Then run `go run . connect localhost:5555` to connect to it!

### Commands

* `/nick`: change display name (for yourself on other user's screen)
* `/quit`: quit the chat
* `/version`: display program version
* `/help`: display available commands
