Class {
	#name : 'MMCPToolRollupToContainerTest',
	#superclass : 'MMCPToolOnResultSetTestCase',
	#category : 'MooseMCP-Tests-Tools',
	#package : 'MooseMCP-Tests',
	#tag : 'Tools'
}

{ #category : 'tests' }
MMCPToolRollupToContainerTest >> testEntityAlreadyMatchingTypeReturnsItself [

	| result |
	result := self callToolWith: {
			          (#setId -> baseClassSetId).
			          (#containerType -> 'Class') } asDictionary.

	self assert: (result at: 'count') equals: 1.
	self assert:
		((result at: 'preview') anyOne includesSubstring: 'BaseClass')
]

{ #category : 'tests' }
MMCPToolRollupToContainerTest >> testRollupClassesToPackagesAggregate [

	| result targets total |
	result := self callToolWith: {
			          (#setId -> allClassesSetId).
			          (#containerType -> 'Package').
			          (#aggregate -> true) } asDictionary.

	self assert: (result at: 'distinctCount') equals: 2.
	targets := result at: 'targets'.
	self assert: targets size equals: 2.
	total := (targets collect: [ :t | t at: 'count' ])
		         inject: 0
		         into: [ :a :b | a + b ].
	self assert: total equals: 4
]

{ #category : 'tests' }
MMCPToolRollupToContainerTest >> testRollupClassesToPackagesNonAggregate [

	| result |
	result := self callToolWith: {
			          (#setId -> allClassesSetId).
			          (#containerType -> 'Package') } asDictionary.

	self assert: (result at: 'count') equals: 2
]

{ #category : 'tests' }
MMCPToolRollupToContainerTest >> testRollupMethodsToClasses [

	| result |
	result := self callToolWith: {
			          (#setId -> allMethodsSetId).
			          (#containerType -> 'Class').
			          (#aggregate -> true) } asDictionary.

	self assert: (result at: 'distinctCount') equals: 3
]

{ #category : 'tests' }
MMCPToolRollupToContainerTest >> testUnknownSetIdRaisesNotFound [

	self
		should: [
				self callToolWith: {
						(#setId -> 'set-does-not-exist').
						(#containerType -> 'Package') } asDictionary ]
		raise: Error
]

{ #category : 'private - calling' }
MMCPToolRollupToContainerTest >> toolClass [

	^ MMCPToolRollupToContainer
]
