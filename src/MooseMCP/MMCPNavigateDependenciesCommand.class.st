Class {
	#name : 'MMCPNavigateDependenciesCommand',
	#superclass : 'MMCPEntitySetCommand',
	#category : 'MooseMCP-Commands',
	#package : 'MooseMCP',
	#tag : 'Commands'
}

{ #category : 'executing' }
MMCPNavigateDependenciesCommand >> execute [

	| setId direction types depth excludeSelfLoops entities originalSet effectiveTypes visited frontier nextFrontier |
	setId := self request stringArgumentNamed: 'setId'.
	direction := self request
		             stringArgumentNamed: 'direction'
		             default: 'outgoing'.
	types := self request
		         stringCollectionArgumentNamed: 'types'
		         default: #( 'inheritance' 'invocation' ).
	depth := self request
		         nonNegativeIntegerArgumentNamed: 'depth'
		         default: 1.
	excludeSelfLoops := self request
		                    booleanArgumentNamed: 'excludeSelfLoops'
		                    default: false.
	entities := self entitiesForSetId: setId.
	originalSet := entities asSet.
	effectiveTypes := (types isNil or: [ types isEmpty ])
		                  ifTrue: [ #( 'inheritance' 'invocation' ) ]
		                  ifFalse: [ types ].
	entities ifNotEmpty: [
			self
				checkRelationshipTypes: effectiveTypes
				in: entities anyOne mooseModel ].
	visited := Set new.
	frontier := entities asOrderedCollection.
	1 to: depth do: [ :level |
			nextFrontier := OrderedCollection new.
			frontier do: [ :e |
					effectiveTypes do: [ :aType |
							(direction = 'outgoing' or: [ direction = 'both' ]) ifTrue: [
									(self relatedTo: e type: aType direction: #outgoing) do: [
											:target |
											(excludeSelfLoops and: [ originalSet includes: target ])
												ifFalse: [
														(visited includes: target) ifFalse: [
																visited add: target.
																nextFrontier add: target ] ] ] ].
							(direction = 'incoming' or: [ direction = 'both' ]) ifTrue: [
									(self relatedTo: e type: aType direction: #incoming) do: [
											:source |
											(excludeSelfLoops and: [ originalSet includes: source ])
												ifFalse: [
														(visited includes: source) ifFalse: [
																visited add: source.
																nextFrontier add: source ] ] ] ] ] ].
			frontier := nextFrontier ].
	^ self registerAndDescribe: visited
]
