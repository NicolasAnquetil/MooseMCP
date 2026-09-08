"
Tests for MMCPToolGetSource: resolving and reading the source-code text of an entity via its sourceAnchor and its model's rootFolder.
"
Class {
	#name : 'MMCPToolGetSourceTest',
	#superclass : 'MMCPToolTestCase',
	#instVars : [
		'sampleFile',
		'anchor'
	],
	#category : 'MooseMCP-Tests-Tools',
	#package : 'MooseMCP-Tests',
	#tag : 'Tools'
}

{ #category : 'private - fixture' }
MMCPToolGetSourceTest >> sampleSourceText [

	^ 'line1' , String lf ,
		'line2' , String lf ,
		'line3' , String lf ,
		'line4' , String lf ,
		'line5'
]

{ #category : 'running' }
MMCPToolGetSourceTest >> setUp [

	| directory |
	super setUp.
	directory := (FileSystem memory / self modelName)
		             ensureCreateDirectory.
	fixture model rootFolder: directory.
	sampleFile := directory / 'Sample.java'.
	sampleFile ensureCreateFile.
	sampleFile writeStreamDo: [ :stream |
		stream nextPutAll: self sampleSourceText ].
	anchor := FamixJavaIndexedFileAnchor new
		          fileName: 'Sample.java';
		          startPos: 7;
		          endPos: 23;
		          element: fixture baseClass;
		          yourself.
	anchor mooseModel: fixture model
]

{ #category : 'tests' }
MMCPToolGetSourceTest >> testRaisesWhenEntityHasNoSourceAnchor [

	self
		should: [
				self callToolWith: {
						(#modelId -> self modelName).
						(#entityId -> fixture subClass mooseID asString) } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolGetSourceTest >> testRaisesWhenEntityIdUnknown [

	self
		should: [
				self callToolWith: {
						(#modelId -> self modelName).
						(#entityId -> '999999999') } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolGetSourceTest >> testRaisesWhenModelIdUnknown [

	self
		should: [
				self callToolWith: {
						(#modelId -> 'NoSuchModel').
						(#entityId -> fixture baseClass mooseID asString) } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolGetSourceTest >> testRaisesWhenSourceFileIsMissing [

	| missingAnchor |
	missingAnchor := FamixJavaIndexedFileAnchor new
		                 fileName: 'DoesNotExist.java';
		                 startPos: 1;
		                 endPos: 1;
		                 element: fixture subClass;
		                 yourself.
	missingAnchor mooseModel: fixture model.

	self
		should: [
				self callToolWith: {
						(#modelId -> self modelName).
						(#entityId -> fixture subClass mooseID asString) } asDictionary ]
		raise: Error
]

{ #category : 'tests' }
MMCPToolGetSourceTest >> testReturnsSourceTextForEntityWithAnchor [

	| result |
	result := self callToolWith: {
			          (#modelId -> self modelName).
			          (#entityId -> fixture baseClass mooseID asString) }
			          asDictionary.

	self
		assert: (result at: 'entityId')
		equals: fixture baseClass mooseID asString.
	self
		assert: (result at: 'qualifiedName')
		equals: fixture baseClass mooseName.
	self assert: (result at: 'startLine') equals: 2.
	self assert: (result at: 'endLine') equals: 4.
	self assert: (result at: 'file') equals: sampleFile fullName.
	self
		assert: (result at: 'source')
		equals:
		'line2' , String lf , 'line3' , String lf , 'line4' , String lf
]

{ #category : 'private - calling' }
MMCPToolGetSourceTest >> toolClass [

	^ MMCPToolGetSource
]
