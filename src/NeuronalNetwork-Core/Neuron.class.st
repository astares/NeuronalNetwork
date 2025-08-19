"
A neuron
"
Class {
	#name : 'Neuron',
	#superclass : 'Object',
	#instVars : [
		'weights',
		'bias',
		'learningRate'
	],
	#category : 'NeuronalNetwork-Core-Base',
	#package : 'NeuronalNetwork-Core',
	#tag : 'Base'
}

{ #category : 'accessing' }
Neuron >> bias [
	"Return the bias of the neuron"

	^ bias
]

{ #category : 'accessing' }
Neuron >> bias: aNumber [
	"Sets the bias of the neuron"

	bias := aNumber
]

{ #category : 'operating' }
Neuron >> feed: inputs [

	|z|
	z := (inputs with: weights collect: [:x :w | x * w ]) sum + bias.
	^ z > 0 ifTrue: [ 1 ] ifFalse: [ 0 ]
]

{ #category : 'initialization' }
Neuron >> initialize [

	super initialize.
	learningRate := 0.1
]

{ #category : 'accessing' }
Neuron >> learningRate [
	"Return the learning rate of the neuron"

	^ learningRate
]

{ #category : 'accessing' }
Neuron >> learningRate: aNumber [
	"Set the learning rate of the neuron"

	learningRate := aNumber
]

{ #category : 'train' }
Neuron >> train: inputs desiredOutput: desiredOutput [
	|theError output newWeight|
	output := self feed: inputs.
	theError := desiredOutput - output.
	inputs 
		withIndexDo: [:anInput :index |
			newWeight := (weights at: index) + (learningRate  * theError * anInput).
			weights at: index put: newWeight ].
	bias := bias + (learningRate  * theError)
]

{ #category : 'accessing' }
Neuron >> weights [
	"Return the weights of the neuron"

	^ weights
]

{ #category : 'accessing' }
Neuron >> weights: someWeightsAsNumbers [
	"Sets the weights of the neuron. Takes a collection of numbers as argument."

	weights := someWeightsAsNumbers
]
