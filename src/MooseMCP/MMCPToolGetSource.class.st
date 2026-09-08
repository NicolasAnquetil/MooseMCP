"
Returns the source code text of a Moose entity that has a source anchor.
"
Class {
	#name : 'MMCPToolGetSource',
	#superclass : 'MMCPToolOnModel',
	#category : 'MooseMCP-Tools',
	#package : 'MooseMCP',
	#tag : 'Tools'
}

{ #category : 'metadata' }
MMCPToolGetSource class >> commandClass [

	^ MMCPGetSourceCommand
]

{ #category : 'defaults' }
MMCPToolGetSource class >> toolName [

	^ 'get_source'
]

{ #category : 'metadata' }
MMCPToolGetSource >> buildInputSchema [

	^ self
		  objectInputSchemaWithProperties: {
				  (self modelIdSchemaPropertyDescribed:
					   'The model containing the entity.').
				  (self entityIdSchemaPropertyDescribed:
					   'Moose entity id whose source code should be retrieved. The entity must have a source anchor.') }
		  required: #( 'modelId' 'entityId' )
]

{ #category : 'metadata' }
MMCPToolGetSource >> description [

	^ 'Return the source code text of an entity that has a source anchor. The file is located by taking the rootFolder of the entity''s Moose model and resolving the source anchor''s relative file name against it.'
]

{ #category : 'private - results' }
MMCPToolGetSource >> successSummaryForResult: result request: aRequest [

	| lineCount |
	lineCount := (result at: 'endLine') - (result at: 'startLine') + 1.
	^ 'Retrieved ' , lineCount asString , ' source line(s) from '
	  , (result at: 'file') , '.'
]

{ #category : 'metadata' }
MMCPToolGetSource >> title [

	^ 'Get Source'
]
