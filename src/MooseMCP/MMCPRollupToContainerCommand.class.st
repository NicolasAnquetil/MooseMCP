Class {
	#name : 'MMCPRollupToContainerCommand',
	#superclass : 'MMCPEntitySetCommand',
	#category : 'MooseMCP-Commands',
	#package : 'MooseMCP',
	#tag : 'Commands'
}

{ #category : 'private - containment' }
MMCPRollupToContainerCommand >> containerFor: anEntity ofType: aTypeName [

	| ancestors |
	(anEntity class name asString asLowercase endsWith:
		 aTypeName asLowercase) ifTrue: [ ^ anEntity ].
	ancestors := self safePerform: #allContainers on: anEntity.
	ancestors ifNil: [ ^ nil ].
	^ ancestors
		  detect: [ :c |
			  c class name asString asLowercase endsWith: aTypeName asLowercase ]
		  ifNone: [ nil ]
]

{ #category : 'executing' }
MMCPRollupToContainerCommand >> execute [

	| setId containerType aggregate entities containers tally sorted |
	setId := self request stringArgumentNamed: 'setId'.
	containerType := self request stringArgumentNamed: 'containerType'.
	aggregate := self request
		             booleanArgumentNamed: 'aggregate'
		             default: false.
	entities := self entitiesForSetId: setId.
	containers := OrderedCollection new.
	entities do: [ :e |
			(self containerFor: e ofType: containerType) ifNotNil: [ :c |
				containers add: c ] ].
	aggregate ifFalse: [ ^ self registerAndDescribe: containers asSet ].
	tally := Dictionary new.
	containers do: [ :c |
		tally at: c put: (tally at: c ifAbsent: [ 0 ]) + 1 ].
	sorted := tally associations asSortedCollection: [ :a :b |
		          a value > b value ].
	^ Dictionary new
		  at: 'targets' put: (sorted collect: [ :assoc |
						   Dictionary new
							   at: 'target'
							   put:
								   ((self safePerform: #mooseName on: assoc key) ifNil: [ '' ]);
							   at: 'count' put: assoc value;
							   yourself ]) asArray;
		  at: 'distinctCount' put: tally size;
		  yourself
]
