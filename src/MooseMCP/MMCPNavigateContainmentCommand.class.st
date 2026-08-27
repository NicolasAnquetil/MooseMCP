Class {
	#name : 'MMCPNavigateContainmentCommand',
	#superclass : 'MMCPEntitySetCommand',
	#category : 'MooseMCP-Commands',
	#package : 'MooseMCP',
	#tag : 'Commands'
}

{ #category : 'private - traversing' }
MMCPNavigateContainmentCommand >> containmentFrom: anEntity direction: aDirection recursive: isRecursive [

	| selector raw |
	selector := aDirection = 'up'
		            ifTrue: [
				            isRecursive
					            ifTrue: [ #allContainers ]
					            ifFalse: [ #containers ] ]
		            ifFalse: [
				            isRecursive
					            ifTrue: [ #allContainedEntities ]
					            ifFalse: [ #containedEntities ] ].
	raw := self safePerform: selector on: anEntity.
	^ raw ifNil: [ #(  ) ]
]

{ #category : 'executing' }
MMCPNavigateContainmentCommand >> execute [

	| setId direction recursive resultType entities results |
	setId := self request stringArgumentNamed: 'setId'.
	direction := self request
		             stringArgumentNamed: 'direction'
		             default: 'down'.
	recursive := self request
		             booleanArgumentNamed: 'recursive'
		             default: false.
	resultType := self request
		              stringArgumentNamed: 'resultType'
		              default: nil.
	entities := self entitiesForSetId: setId.
	results := Set new.
	entities do: [ :e |
			(self containmentFrom: e direction: direction recursive: recursive)
				do: [ :related | results add: related ] ].
	(resultType notNil and: [ resultType notEmpty ]) ifTrue: [
			results := results select: [ :r |
				           r class name asString asLowercase endsWith:
					           resultType asLowercase ] ].
	^ self registerAndDescribe: results
]
