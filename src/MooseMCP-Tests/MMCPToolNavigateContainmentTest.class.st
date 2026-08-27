Class {
	#name : 'MMCPToolNavigateContainmentTest',
	#superclass : 'MMCPToolOnResultSetTestCase',
	#category : 'MooseMCP-Tests-Tools',
	#package : 'MooseMCP-Tests',
	#tag : 'Tools'
}

{ #category : 'tests' }
MMCPToolNavigateContainmentTest >> testContainedEntitiesFromClass [

	| result |
	result := self callToolWith: {
			          (#setId -> baseClassSetId).
			          (#direction -> 'down') } asDictionary.

	self assert: (result at: 'count') equals: 1.
	self assert:
		((result at: 'preview') anyOne includesSubstring: 'baseMethod')
]

{ #category : 'tests' }
MMCPToolNavigateContainmentTest >> testContainersFromMethod [

	| result |
	result := self callToolWith: {
			          (#setId -> baseMethodSetId).
			          (#direction -> 'up') } asDictionary.

	self assert: (result at: 'count') equals: 1.
	self assert:
		((result at: 'preview') anyOne includesSubstring: 'BaseClass')
]

{ #category : 'tests' }
MMCPToolNavigateContainmentTest >> testRecursiveContainersFromAllClassesReturnBothPackages [

	| result |
	result := self callToolWith: {
			          (#setId -> allClassesSetId).
			          (#direction -> 'up').
			          (#recursive -> true).
			          (#resultType -> 'Package') } asDictionary.

	self assert: (result at: 'count') equals: 2
]

{ #category : 'tests' }
MMCPToolNavigateContainmentTest >> testRecursiveContainersReachPackage [

	| result |
	result := self callToolWith: {
			          (#setId -> baseMethodSetId).
			          (#direction -> 'up').
			          (#recursive -> true).
			          (#resultType -> 'Package') } asDictionary.

	self assert: (result at: 'count') equals: 1.
	self assert:
		((result at: 'preview') anyOne includesSubstring: 'package1')
]

{ #category : 'tests' }
MMCPToolNavigateContainmentTest >> testUnknownSetIdRaisesNotFound [

	self
		should: [
				self callToolWith: {
						(#setId -> 'set-does-not-exist').
						(#direction -> 'down') } asDictionary ]
		raise: Error
]

{ #category : 'private - calling' }
MMCPToolNavigateContainmentTest >> toolClass [

	^ MMCPToolNavigateContainment
]
