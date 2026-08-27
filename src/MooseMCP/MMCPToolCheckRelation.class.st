Class {
	#name : 'MMCPToolCheckRelation',
	#superclass : 'MMCPToolOnModel',
	#category : 'MooseMCP-Tools',
	#package : 'MooseMCP',
	#tag : 'Tools'
}

{ #category : 'metadata' }
MMCPToolCheckRelation class >> commandClass [

	^ MMCPCheckRelationCommand
]

{ #category : 'defaults' }
MMCPToolCheckRelation class >> toolName [

	^ 'check_relation'
]

{ #category : 'metadata' }
MMCPToolCheckRelation >> buildInputSchema [

	^ self
		  objectInputSchemaWithProperties: {
				  (self modelIdSchemaPropertyDescribed:
					   'The model containing both entities.').
				  (self
					   schemaPropertyNamed: 'fromEntityId'
					   type: 'string'
					   description: 'The entity the dependency would originate from.').
				  (self
					   schemaPropertyNamed: 'toEntityId'
					   type: 'string'
					   description: 'The entity being depended on.').
				  self checkRelationTypesSchemaProperty.
				  (self
					   integerSchemaPropertyNamed: 'depth'
					   description:
					   'How many hops to search before giving up (1 = direct only).'
					   default: 1) }
		  required: #( 'modelId' 'fromEntityId' 'toEntityId' )
]

{ #category : 'private - schema' }
MMCPToolCheckRelation >> checkRelationTypesSchemaProperty [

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
			   'Dependency types to search through; omit for a sensible default set (inheritance, invocation).')
		  items: itemsProperty;
		  yourself
]

{ #category : 'metadata' }
MMCPToolCheckRelation >> description [

	^ 'Cheap boolean check for whether a dependency exists between two entities, without materializing the full edge set.'
]

{ #category : 'private - results' }
MMCPToolCheckRelation >> successSummaryForResult: result request: aRequest [

	^ (result at: 'exists')
		  ifTrue: [
				  'Dependency found (' , (result at: 'witnessType') , ', depth '
				  , (result at: 'depthFound') asString , ').' ]
		  ifFalse: [
				  'No dependency found within depth '
				  , (result at: 'depthSearched') asString , '.' ]
]

{ #category : 'metadata' }
MMCPToolCheckRelation >> title [

	^ 'Check Relation'
]
