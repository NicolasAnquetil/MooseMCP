Class {
	#name : 'MooseMCPWithServerAbstractTest',
	#superclass : 'TestCase',
	#instVars : [
		'mcpServer'
	],
	#category : 'MooseMCP-Tests-Tools',
	#package : 'MooseMCP-Tests',
	#tag : 'Tools'
}

{ #category : 'running' }
MooseMCPWithServerAbstractTest >> setUp [

	super setUp.

	mcpServer := MCP profile: MMCPProfile new.
	mcpServer
		observabilityExportDirectory: nil;
		useContentAndStructuredContentToolResponses
]

{ #category : 'running' }
MooseMCPWithServerAbstractTest >> toolRegistry [

	^mcpServer toolRegistry
]
