"
Resolves the source code text for an entity's source anchor by combining its Moose model's rootFolder with the anchor's relative file name.
"
Class {
	#name : 'MMCPGetSourceCommand',
	#superclass : 'MMCPCommand',
	#category : 'MooseMCP-Commands',
	#package : 'MooseMCP',
	#tag : 'Commands'
}

{ #category : 'executing' }
MMCPGetSourceCommand >> execute [

	| modelId entityId model entity anchor fileName rootFolder fileReference lines startLine endLine sourceText result |
	modelId := self request stringArgumentNamed: 'modelId'.
	entityId := self request stringArgumentNamed: 'entityId'.
	model := self modelNamed: modelId.
	entity := self entityWithId: entityId in: model.

	anchor := self safePerform: #sourceAnchor on: entity.
	anchor ifNil: [
			MCPCommandError
				signalErrorCode: #NoSourceAnchor
				message: 'Entity has no source anchor: ' , entityId asString , '.'
				details: { (#entityId -> entityId) } asDictionary ].

	fileName := self safePerform: #fileName on: anchor.
	rootFolder := model rootFolder.
	fileReference := rootFolder asFileReference / fileName.
	fileReference exists ifFalse: [
			MCPCommandError
				signalErrorCode: #SourceFileNotFound
				message: 'Source file not found: ' , fileReference fullName , '.'
				details: { (#file -> fileReference fullName) } asDictionary ].

	startLine := self safePerform: #startLine on: anchor.
	endLine := self safePerform: #endLine on: anchor.
	lines := fileReference contents lines.
	sourceText := String streamContents: [ :stream |
			              (lines
				               copyFrom: (startLine max: 1)
				               to: (endLine min: lines size)) do: [ :line |
					              stream
						              nextPutAll: line;
						              nextPut: Character lf ] ].

	result := Dictionary new.
	result at: 'entityId' put: entityId.
	result
		at: 'qualifiedName'
		put: (self safePerform: #mooseName on: entity).
	result at: 'file' put: fileReference fullName.
	result at: 'startLine' put: startLine.
	result at: 'endLine' put: endLine.
	result at: 'source' put: sourceText.
	^ result
]
