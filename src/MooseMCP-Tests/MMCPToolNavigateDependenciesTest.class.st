Class {
	#name : 'MMCPToolNavigateDependenciesTest',
	#superclass : 'MMCPToolOnResultSetTestCase',
	#category : 'MooseMCP-Tests-Tools',
	#package : 'MooseMCP-Tests',
	#tag : 'Tools'
}

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testDepthFollowsTransitively [

	| setId result1 result2 |
	setId := MMCPEntitySetRegistry default registerSet:
		         (OrderedCollection with: fixture otherMethod).
	result1 := self callToolWith: {
			           (#setId -> setId).
			           (#direction -> 'outgoing').
			           (#types -> #( 'invocation' )).
			           (#depth -> 1) } asDictionary.
	result2 := self callToolWith: {
			           (#setId -> setId).
			           (#direction -> 'outgoing').
			           (#types -> #( 'invocation' )).
			           (#depth -> 2) } asDictionary.

	self assert: (result1 at: 'count') equals: 1.
	self assert: (result2 at: 'count') equals: 2
]

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testExcludeSelfLoopsDropsInternalTargets [
	"allMethodsSetId is {baseMethod, subMethod, otherMethod}. subMethod invokes baseMethod and
	otherMethod invokes subMethod: both invocation targets are already members of the input set,
	so excludeSelfLoops should drop them entirely."

	| result |
	result := self callToolWith: {
			          (#setId -> allMethodsSetId).
			          (#direction -> 'outgoing').
			          (#types -> #( 'invocation' )).
			          (#excludeSelfLoops -> true) } asDictionary.

	self assert: (result at: 'count') equals: 0
]

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testIncomingInvocationFromBaseMethod [

	| result |
	result := self callToolWith: {
			          (#setId -> baseMethodSetId).
			          (#direction -> 'incoming').
			          (#types -> #( 'invocation' )) } asDictionary.

	self assert: (result at: 'count') equals: 1.
	self assert:
		((result at: 'preview') anyOne includesSubstring: 'subMethod')
]

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testOutgoingInvocationFromSubMethod [

	| setId result |
	setId := MMCPEntitySetRegistry default registerSet:
		         (OrderedCollection with: fixture subMethod).
	result := self callToolWith: {
			          (#setId -> setId).
			          (#direction -> 'outgoing').
			          (#types -> #( 'invocation' )) } asDictionary.

	self assert: (result at: 'count') equals: 1.
	self assert:
		((result at: 'preview') anyOne includesSubstring: 'baseMethod')
]

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testUnknownSetIdRaisesNotFound [

	self
		should: [
				self callToolWith: {
						(#setId -> 'set-does-not-exist').
						(#types -> #( 'invocation' )) } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testUnknownTypeRaisesError [

	self
		should: [
				self callToolWith: {
						(#setId -> baseClassSetId).
						(#types -> #( 'bogus' )) } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolNavigateDependenciesTest >> testWithoutExcludeSelfLoopsIncludesInternalTargets [

	| result |
	result := self callToolWith: {
			          (#setId -> allMethodsSetId).
			          (#direction -> 'outgoing').
			          (#types -> #( 'invocation' )) } asDictionary.

	self assert: (result at: 'count') equals: 2
]

{ #category : 'private - calling' }
MMCPToolNavigateDependenciesTest >> toolClass [

	^ MMCPToolNavigateDependencies
]
