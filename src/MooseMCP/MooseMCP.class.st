Class {
	#name : 'MooseMCP',
	#superclass : 'MCP',
	#category : 'MooseMCP',
	#package : 'MooseMCP'
}

{ #category : 'initialization' }
MooseMCP >> initialize [ 

	super initialize.

	self profile: MMCPProfile new.
	self observability: MooseMCPParamsObservabilityBackend new.
	self observabilityExportDirectory: MCPLocalObservabilityBackend defaultExportDirectory.
	self observabilityEnabled: true.
]
