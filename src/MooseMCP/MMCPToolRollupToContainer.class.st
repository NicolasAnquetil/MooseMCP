Class {
	#name : 'MMCPToolRollupToContainer',
	#superclass : 'MMCPToolOnResultSet',
	#category : 'MooseMCP-Tools',
	#package : 'MooseMCP',
	#tag : 'Tools'
}

{ #category : 'metadata' }
MMCPToolRollupToContainer class >> commandClass [

	^ MMCPRollupToContainerCommand
]

{ #category : 'defaults' }
MMCPToolRollupToContainer class >> toolName [

	^ 'rollup_to_container'
]

{ #category : 'metadata' }
MMCPToolRollupToContainer >> buildInputSchema [

	^ self
		  objectInputSchemaWithProperties: {
				  (self setIdSchemaPropertyDescribed: 'The entity set to roll up.').
				  (self
					   schemaPropertyNamed: 'containerType'
					   type: 'string'
					   description:
					   'Famix type name of the enclosing container to roll up to, e.g. Package, Class.').
				  (self
					   booleanSchemaPropertyNamed: 'aggregate'
					   description:
					   'If true, return deduplicated {target, count} pairs directly instead of registering a new set.'
					   default: false) }
		  required: #( 'setId' 'containerType' )
]

{ #category : 'metadata' }
MMCPToolRollupToContainer >> description [

	^ 'Scope-shift every entity in a set up to its nearest enclosing container of a given type (e.g. Package, Class), optionally grouping and counting.'
]

{ #category : 'private - results' }
MMCPToolRollupToContainer >> successSummaryForResult: result request: aRequest [

	^ (result includesKey: 'setId')
		  ifTrue: [
				  (result at: 'count') asString , ' entities in new set '
				  , (result at: 'setId') , '.' ]
		  ifFalse: [
				  (result at: 'distinctCount') asString
				  , ' distinct container(s) found.' ]
]

{ #category : 'metadata' }
MMCPToolRollupToContainer >> title [

	^ 'Rollup To Container'
]
