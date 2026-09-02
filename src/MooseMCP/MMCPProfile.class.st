Class {
	#name : 'MMCPProfile',
	#superclass : 'MCPProfile',
	#category : 'MooseMCP',
	#package : 'MooseMCP'
}

{ #category : 'accessing' }
MMCPProfile >> toolClasses [

	^ { MCPToolSearchTools.
		  MCPToolGetTool.
		  MCPToolCallTool }
		,
		MMCPTool concreteSubclasses
]
