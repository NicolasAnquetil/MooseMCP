"
My default registrations are every concrete MooseMCP tool plus a fixed selection of the original MCP tools (the tool-catalog tools: search_tools, get_tool, call_tool), instead of every built-in Pharo-code tool that MCPToolRegistry registers by default.
"
Class {
	#name : 'MMCPToolRegistry',
	#superclass : 'MCPToolRegistry',
	#category : 'MooseMCP-Server',
	#package : 'MooseMCP',
	#tag : 'Server'
}

{ #category : 'metadata' }
MMCPToolRegistry class >> builtInToolClasses [
	"The selection of original MCP tools kept static on MMCP, on top of all MooseMCP tools."

	^ {
		  MCPToolSearchTools.
		  MCPToolGetTool.
		  MCPToolCallTool }
]

{ #category : 'metadata' }
MMCPToolRegistry class >> mooseToolClasses [

	^ MMCPTool concreteSubclasses asArray
]

{ #category : 'registrations' }
MMCPToolRegistry >> defaultRegistrations [

	| tools |
	tools := self class builtInToolClasses , self class mooseToolClasses
		         collect: [ :toolClass | toolClass newForRegistry: self ].
	tools sort: [ :left :right |
			left groupName = right groupName
				ifTrue: [ left name <= right name ]
				ifFalse: [ left groupName <= right groupName ] ].
	^ tools collect: [ :tool | MCPToolRegistration tool: tool ]
]
