Class {
	#name : 'MMCPCheckRelationCommand',
	#superclass : 'MMCPCommand',
	#category : 'MooseMCP-Commands',
	#package : 'MooseMCP',
	#tag : 'Commands'
}

{ #category : 'executing' }
MMCPCheckRelationCommand >> execute [

	| modelId fromId toId types depth model fromEntity toEntity effectiveTypes visited frontier nextFrontier |
	modelId := self request stringArgumentNamed: 'modelId'.
	fromId := self request stringArgumentNamed: 'fromEntityId'.
	toId := self request stringArgumentNamed: 'toEntityId'.
	types := self request
		         stringCollectionArgumentNamed: 'types'
		         default: #( 'inheritance' 'invocation' ).
	depth := self request
		         nonNegativeIntegerArgumentNamed: 'depth'
		         default: 1.
	model := self modelNamed: modelId.
	fromEntity := self entityWithId: fromId in: model.
	toEntity := self entityWithId: toId in: model.
	effectiveTypes := (types isNil or: [ types isEmpty ])
		                  ifTrue: [ #( 'inheritance' 'invocation' ) ]
		                  ifFalse: [ types ].
	self checkRelationshipTypes: effectiveTypes in: model.
	visited := Set new.
	visited add: fromEntity.
	frontier := OrderedCollection with: fromEntity.
	1 to: depth do: [ :level |
			nextFrontier := OrderedCollection new.
			frontier do: [ :e |
					effectiveTypes do: [ :aType |
							(self relatedTo: e type: aType direction: #outgoing) do: [
									:target |
									target = toEntity ifTrue: [
											^ Dictionary new
												  at: 'exists' put: true;
												  at: 'depthFound' put: level;
												  at: 'witnessType' put: aType;
												  yourself ].
									(visited includes: target) ifFalse: [
											visited add: target.
											nextFrontier add: target ] ] ] ].
			frontier := nextFrontier ].
	^ Dictionary new
		  at: 'exists' put: false;
		  at: 'depthSearched' put: depth;
		  at: 'witnessType' put: nil;
		  yourself
]
