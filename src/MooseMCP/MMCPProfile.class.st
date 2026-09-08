Class {
	#name : 'MMCPProfile',
	#superclass : 'MCPProfile',
	#category : 'MooseMCP-Server',
	#package : 'MooseMCP',
	#tag : 'Server'
}

{ #category : 'accessing' }
MMCPProfile >> toolClasses [

	^ { MCPToolSearchTools.
		  MCPToolGetTool.
		  MCPToolCallTool }
		,
		MMCPTool concreteSubclasses
]
