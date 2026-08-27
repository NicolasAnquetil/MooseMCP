Class {
	#name : 'MMCPToolNavigateDependencies',
	#superclass : 'MMCPToolOnResultSet',
	#category : 'MooseMCP-Tools',
	#package : 'MooseMCP',
	#tag : 'Tools'
}

{ #category : 'metadata' }
MMCPToolNavigateDependencies class >> commandClass [

	^ MMCPNavigateDependenciesCommand
]

{ #category : 'defaults' }
MMCPToolNavigateDependencies class >> toolName [

	^ 'navigate_dependencies'
]

{ #category : 'metadata' }
MMCPToolNavigateDependencies >> buildInputSchema [

	^ self
		  objectInputSchemaWithProperties: {
				  (self setIdSchemaPropertyDescribed:
					   'The entity set to navigate from.').
				  (self
					   stringEnumSchemaPropertyNamed: 'direction'
					   description: 'Which direction of dependency to follow.'
					   values: #( 'incoming' 'outgoing' 'both' )
					   default: 'outgoing').
				  self dependencyTypesSchemaProperty.
				  (self
					   integerSchemaPropertyNamed: 'depth'
					   description: '1 = direct only; >1 follows transitively.'
					   default: 1).
				  (self
					   booleanSchemaPropertyNamed: 'excludeSelfLoops'
					   description:
					   'Exclude targets that are also members of the input set, to see only what leaves the set (e.g. a subsystem''s external dependencies).'
					   default: false) }
		  required: #( 'setId' )
]

{ #category : 'private - schema' }
MMCPToolNavigateDependencies >> dependencyTypesSchemaProperty [

	| itemsProperty |
	itemsProperty := MCPStructureProperties new
		                 type: 'string';
		                 description:
			                 'A Famix association type for this model (e.g. Inheritance, Invocation, Access, Reference; case-insensitive). Valid names depend on the model''s metamodel.';
		                 yourself.
	^ (self
		   schemaPropertyNamed: 'types'
		   type: 'array'
		   description:
			   'Dependency types to follow; omit for a sensible default set (inheritance, invocation).')
		  items: itemsProperty;
		  yourself
]

{ #category : 'metadata' }
MMCPToolNavigateDependencies >> description [

	^ 'Follow dependency associations (inheritance, invocation, access, or model-specific types) from every entity in a set, producing a new set of related entities.'
]

{ #category : 'private - results' }
MMCPToolNavigateDependencies >> successSummaryForResult: result request: aRequest [

	^ (result at: 'count') asString , ' entities in new set '
	  , (result at: 'setId') , '.'
]

{ #category : 'metadata' }
MMCPToolNavigateDependencies >> title [

	^ 'Navigate Dependencies'
]
