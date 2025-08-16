"
A neuron
"
Class {
	#name : 'Neuron',
	#superclass : 'Object',
	#instVars : [
		'weights',
		'bias'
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
