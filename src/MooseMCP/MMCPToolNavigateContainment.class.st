Class {
	#name : 'MMCPToolNavigateContainment',
	#superclass : 'MMCPToolOnResultSet',
	#category : 'MooseMCP-Tools',
	#package : 'MooseMCP',
	#tag : 'Tools'
}

{ #category : 'metadata' }
MMCPToolNavigateContainment class >> commandClass [

	^ MMCPNavigateContainmentCommand
]

{ #category : 'defaults' }
MMCPToolNavigateContainment class >> toolName [

	^ 'navigate_containment'
]

{ #category : 'metadata' }
MMCPToolNavigateContainment >> buildInputSchema [

	^ self
		  objectInputSchemaWithProperties: {
				  (self setIdSchemaPropertyDescribed:
					   'The entity set to navigate from.').
				  (self
					   stringEnumSchemaPropertyNamed: 'direction'
					   description:
					   'up = containers (parents); down = containedEntities (children).'
					   values: #( 'up' 'down' )
					   default: 'down').
				  (self
					   booleanSchemaPropertyNamed: 'recursive'
					   description:
					   'Follow the containment hierarchy transitively instead of one level.'
					   default: false).
				  (self
					   schemaPropertyNamed: 'resultType'
					   type: 'string'
					   description:
					   'Optional Famix type name to keep in the result (e.g. Class, Method, Package, Attribute); omit to keep every contained/containing type.') }
		  required: #( 'setId' )
]

{ #category : 'metadata' }
MMCPToolNavigateContainment >> description [

	^ 'Move through the containment hierarchy (package/class/method/attribute nesting) from every entity in a set, producing a new set of containers or contained entities.'
]

{ #category : 'private - results' }
MMCPToolNavigateContainment >> successSummaryForResult: result request: aRequest [

	^ (result at: 'count') asString , ' entities in new set '
	  , (result at: 'setId') , '.'
]

{ #category : 'metadata' }
MMCPToolNavigateContainment >> title [

	^ 'Navigate Containment'
]
