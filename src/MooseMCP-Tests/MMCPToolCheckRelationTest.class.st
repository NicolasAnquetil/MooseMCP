Class {
	#name : 'MMCPToolCheckRelationTest',
	#superclass : 'MMCPToolTestCase',
	#category : 'MooseMCP-Tests-Tools',
	#package : 'MooseMCP-Tests',
	#tag : 'Tools'
}

{ #category : 'tests' }
MMCPToolCheckRelationTest >> testDirectInvocationFound [

	| result |
	result := self callToolWith: {
			          (#modelId -> self modelName).
			          (#fromEntityId -> fixture subMethod mooseID asString).
			          (#toEntityId -> fixture baseMethod mooseID asString).
			          (#types -> #( 'invocation' )) } asDictionary.

	self assert: (result at: 'exists').
	self assert: (result at: 'witnessType') equals: 'invocation'.
	self assert: (result at: 'depthFound') equals: 1
]

{ #category : 'tests' }
MMCPToolCheckRelationTest >> testInheritanceRelation [

	| result |
	result := self callToolWith: {
			          (#modelId -> self modelName).
			          (#fromEntityId -> fixture subClass mooseID asString).
			          (#toEntityId -> fixture baseClass mooseID asString).
			          (#types -> #( 'inheritance' )) } asDictionary.

	self assert: (result at: 'exists').
	self assert: (result at: 'witnessType') equals: 'inheritance'
]

{ #category : 'tests' }
MMCPToolCheckRelationTest >> testNoRelationReturnsFalse [

	| result |
	result := self callToolWith: {
			          (#modelId -> self modelName).
			          (#fromEntityId -> fixture isolatedClass mooseID asString).
			          (#toEntityId -> fixture baseClass mooseID asString) }
			          asDictionary.

	self deny: (result at: 'exists').
	self assert: (result at: 'depthSearched') equals: 1
]

{ #category : 'tests' }
MMCPToolCheckRelationTest >> testRaisesWhenEntityIdUnknown [

	self
		should: [
				self callToolWith: {
						(#modelId -> self modelName).
						(#fromEntityId -> 'nope').
						(#toEntityId -> fixture baseClass mooseID asString) }
						asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolCheckRelationTest >> testRaisesWhenRelationshipTypeUnknown [

	self
		should: [
				self callToolWith: {
						(#modelId -> self modelName).
						(#fromEntityId -> fixture baseClass mooseID asString).
						(#toEntityId -> fixture subClass mooseID asString).
						(#types -> #( 'bogus' )) } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolCheckRelationTest >> testTransitiveRequiresSufficientDepth [

	| depth1 depth2 |
	depth1 := self callToolWith: {
			          (#modelId -> self modelName).
			          (#fromEntityId -> fixture otherMethod mooseID asString).
			          (#toEntityId -> fixture baseMethod mooseID asString).
			          (#types -> #( 'invocation' )).
			          (#depth -> 1) } asDictionary.
	depth2 := self callToolWith: {
			          (#modelId -> self modelName).
			          (#fromEntityId -> fixture otherMethod mooseID asString).
			          (#toEntityId -> fixture baseMethod mooseID asString).
			          (#types -> #( 'invocation' )).
			          (#depth -> 2) } asDictionary.

	self deny: (depth1 at: 'exists').
	self assert: (depth2 at: 'exists').
	self assert: (depth2 at: 'depthFound') equals: 2
]

{ #category : 'private - calling' }
MMCPToolCheckRelationTest >> toolClass [

	^ MMCPToolCheckRelation
]
