"
A NeuronTest is a test class for testing the behavior of Neuron
"
Class {
	#name : 'NeuronTest',
	#superclass : 'TestCase',
	#category : 'NeuronalNetwork-Core-Tests-Base',
	#package : 'NeuronalNetwork-Core-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
NeuronTest >> digitalComparator: inputs [
	"Return an array of three elements"
	
	|not and nor a b aGb aEb aLb notA notB|
	a := inputs first.
	b := inputs second.
	and := self newNeuron weights: #(1 1); bias: -1.5. 
	not := self newNeuron weights: #(-1); bias: 0.5. 
	nor := self newNeuron weights: #(-1 -1); bias: 0.5. 
	notA := not feed: { a }.
	notB := not feed: { b }.
	
	aLb := and feed: {  notA . b }.
	aGb := and feed: {  a . notB }.
	aEb := nor feed: { aGb . aLb }.
	^ { aGb . aEb . aLb }
	
]

{ #category : 'accessing' }
NeuronTest >> newNeuron [

	^ Neuron new

	
]

{ #category : 'tests' }
NeuronTest >> testAND [ 
	|p|
	p := self newNeuron.
	p weights: #(1 1).
	p bias: -1.5.
	
	self assert: (p feed: #(0 0)) equals: 0.
	self assert: (p feed: #(0 1)) equals: 0.
	self assert: (p feed: #(1 0)) equals: 0.
	self assert: (p feed: #(1 1)) equals: 1.
]

{ #category : 'tests' }
NeuronTest >> testDigitalComparator [

	 self assert: (self digitalComparator:  #(0 0)) equals: #(0 1 0).
	 self assert: (self digitalComparator:  #(0 1)) equals: #(0 0 1).	
	 self assert: (self digitalComparator:  #(1 0)) equals: #(1 0 0).
	 self assert: (self digitalComparator:  #(1 1)) equals: #(0 1 0).	
]

{ #category : 'tests' }
NeuronTest >> testNOR [
	|p|
	p := self newNeuron.
	p weights: #(-1 -1).
	p bias: 0.5.
	
	self assert: (p feed: #(0 0)) equals: 1.
	self assert: (p feed: #(0 1)) equals: 0.
	self assert: (p feed: #(1 0)) equals: 0.
	self assert: (p feed: #(1 1)) equals: 0.
]

{ #category : 'tests' }
NeuronTest >> testNOT [
	|p|
	p := self newNeuron.
	p weights: #(-1).
	p bias: 0.5.
	
	self assert: (p feed: #(1)) equals: 0.
	self assert: (p feed: #(0)) equals: 1.

]

{ #category : 'tests' }
NeuronTest >> testOR [
	|p|
	p := self newNeuron.
	p weights: #(1 1).
	p bias: -0.5.
	
	self assert: (p feed: #(0 0)) equals: 0.
	self assert: (p feed: #(0 1)) equals: 1.
	self assert: (p feed: #(1 0)) equals: 1.
	self assert: (p feed: #(1 1)) equals: 1.
]

{ #category : 'tests' }
NeuronTest >> testSmallExample [

	|p result |
	p := self newNeuron.
	p weights: #(1 2).
	p bias: -2.
	result := p feed: #(5 2).
	
	self assert: result equals: 1
]

{ #category : 'tests' }
NeuronTest >> testTrainingAND [

	|p|
	p := self newNeuron.
	p weights: #(-1 -1) copy.
	p bias: 2.
	
	40 timesRepeat: [ 
		p train: #(0 0) desiredOutput: 0. 
		p train: #(0 1) desiredOutput: 0.		
		p train: #(1 0) desiredOutput: 0.
		p train: #(1 1) desiredOutput: 1.						
	].

	self assert: (p feed: #(0 0)) equals: 0.
	self assert: (p feed: #(0 1)) equals: 0.
	self assert: (p feed: #(1 0)) equals: 0.
	self assert: (p feed: #(1 1)) equals: 1.
]

{ #category : 'tests' }
NeuronTest >> testTrainingNOR [

	|p|
	p := self newNeuron.
	p weights: #(-1 -1) copy.
	p bias: 2.
	
	40 timesRepeat: [ 
		p train: #(0 0) desiredOutput: 1. 
		p train: #(0 1) desiredOutput: 0.				
		p train: #(1 0) desiredOutput: 0.				
		p train: #(1 1) desiredOutput: 0.																
	].

	self assert: (p feed: #(0 0)) equals: 1.
	self assert: (p feed: #(0 1)) equals: 0.
	self assert: (p feed: #(1 0)) equals: 0.
	self assert: (p feed: #(1 1)) equals: 0.
]

{ #category : 'tests' }
NeuronTest >> testTrainingNOT [

	|p|
	p := self newNeuron.
	p weights: #(-1) copy.
	p bias: 2.
	
	40 timesRepeat: [ 
		p train: #(0) desiredOutput: 1. 
		p train: #(1) desiredOutput: 0.				
	].

	self assert: (p feed: #(0)) equals: 1.
	self assert: (p feed: #(1)) equals: 0.

]

{ #category : 'tests' }
NeuronTest >> testTrainingOR [

	|p|
	p := self newNeuron.
	p weights: #(-1 -1) copy.
	p bias: 2.
	
	40 timesRepeat: [ 
		p train: #(0 0) desiredOutput: 0. 
		p train: #(0 1) desiredOutput: 1.		
		p train: #(1 0) desiredOutput: 1.
		p train: #(1 1) desiredOutput: 1.						
	].

	self assert: (p feed: #(0 0)) equals: 0.
	self assert: (p feed: #(0 1)) equals: 1.
	self assert: (p feed: #(1 0)) equals: 1.
	self assert: (p feed: #(1 1)) equals: 1.
]

{ #category : 'tests' }
NeuronTest >> testWrongFeeding [
	|p|
	p := self newNeuron.
	p weights: #(-1).
	p bias: 0.5.
	
	self should: [ p feed: #(1 1) ] raise: Error
]
