"
I am the MCP server for MooseMCP. My tool registry is seeded with every concrete MooseMCP tool plus a fixed selection of the original MCP tools (the tool-catalog tools: search_tools, get_tool, call_tool), instead of the full set of built-in Pharo-code tools that MCP registers by default.
"
Class {
	#name : 'MMCP',
	#superclass : 'MCP',
	#category : 'MooseMCP-Server',
	#package : 'MooseMCP',
	#tag : 'Server'
}

{ #category : 'accessing' }
MMCP >> toolRegistry [

	^ toolRegistry ifNil: [ toolRegistry := MMCPToolRegistry new ]
]
