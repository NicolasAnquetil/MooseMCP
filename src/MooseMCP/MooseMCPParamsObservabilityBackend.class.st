"
A MCPLocalObservabilityBackend that additionally logs the input parameters of each tool call, not just its name and timing.
"
Class {
	#name : 'MooseMCPParamsObservabilityBackend',
	#superclass : 'MCPLocalObservabilityBackend',
	#category : 'MooseMCP-Observability',
	#package : 'MooseMCP',
	#tag : 'Observability'
}

{ #category : 'initialization' }
MooseMCPParamsObservabilityBackend >> initialize [

	super initialize.
	self exportDirectory: self class defaultExportDirectory
]

{ #category : 'private - logging' }
MooseMCPParamsObservabilityBackend >> parametersLogStringFor: inputObject [

	inputObject ifNil: [ ^ '(no params)' ].
	^ [ STONJSON toString: inputObject ]
		  on: Error
		  do: [ :ignored | inputObject printString ]
]

{ #category : 'recording' }
MooseMCPParamsObservabilityBackend >> recordToolCallStart: aToolName input: inputObject dispatchPath: dispatchPath context: contextDictionary [

	| record |
	record := super
		          recordToolCallStart: aToolName
		          input: inputObject
		          dispatchPath: dispatchPath
		          context: contextDictionary.
	record ifNotNil: [
			self recordLog:
				'Params tool ' , aToolName asString , ' #' , record id asString
				, ' - ' , (self parametersLogStringFor: inputObject) ].
	^ record
]
