'From Cuis7.11 [latest update: #8442] on 1 January 2027 at 7:52:59 pm'!
'Description Accept == with self when defining ='!
!provides: 'SmalltalkMentorTests' '1.33.0'!
!requires: 'SmalltalkMentor' '0.0.0' '*.*.*'!
SystemOrganization addCategory: #SmalltalkMentorTests!


!classDefinition: #SmalltalkMentorFixedHeuristicTest category: #SmalltalkMentorTests!
TestCase subclass: #SmalltalkMentorFixedHeuristicTest
	instanceVariableNames: 'review fixtures'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmalltalkMentorTests'!
!classDefinition: 'SmalltalkMentorFixedHeuristicTest class' category: #SmalltalkMentorTests!
SmalltalkMentorFixedHeuristicTest class
	instanceVariableNames: ''!

!classDefinition: #SmalltalkMentorHeuristicTest category: #SmalltalkMentorTests!
TestCase subclass: #SmalltalkMentorHeuristicTest
	instanceVariableNames: 'mentor'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmalltalkMentorTests'!
!classDefinition: 'SmalltalkMentorHeuristicTest class' category: #SmalltalkMentorTests!
SmalltalkMentorHeuristicTest class
	instanceVariableNames: ''!

!classDefinition: #SmalltalkMentorMethodHeuristicTest category: #SmalltalkMentorTests!
TestCase subclass: #SmalltalkMentorMethodHeuristicTest
	instanceVariableNames: 'fixture fixtureTestCase fixtureSubclass'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmalltalkMentorTests'!
!classDefinition: 'SmalltalkMentorMethodHeuristicTest class' category: #SmalltalkMentorTests!
SmalltalkMentorMethodHeuristicTest class
	instanceVariableNames: ''!


!SmalltalkMentorFixedHeuristicTest methodsFor: 'running' stamp: 'HAW 9/Sep/2026, 2:55:10 pm (UTC)'!
setUp

	review := SmalltalkMentorClassReview new.
	fixtures := OrderedCollection new! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'running' stamp: 'HAW 18/Aug/2026, 6:56:14 pm (UTC)'!
tearDown

	fixtures reverse do: [ :eachFixtureClass | eachFixtureClass removeFromSystem ].
	fixtures := OrderedCollection new! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
labelsOf: nodes

	^(nodes collect: [ :each | each asString ]) asArray! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:33:48 am (UTC)'!
newFixture

	^self newFixtureInstanceVariableNames: '' classVariableNames: ''! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:01:37 am (UTC)'!
newFixtureClassNamed: aClassNameSymbol superclass: aSuperclass

	| createdClass |

	createdClass := aSuperclass subclass: aClassNameSymbol
		instanceVariableNames: ''
		classVariableNames: ''
		poolDictionaries: ''
		category: 'SMMentorFixtures'.
	fixtures add: createdClass.
	^createdClass! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:01:37 am (UTC)'!
newFixtureInstanceVariableNames: instanceNames classVariableNames: classNames

	| createdClass |

	createdClass := Object subclass: #SMMentorFixture
		instanceVariableNames: instanceNames
		classVariableNames: classNames
		poolDictionaries: ''
		category: 'SMMentorFixtures'.
	fixtures add: createdClass.
	^createdClass! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:33:51 am (UTC)'!
newFixtureWithInstanceVariableNames: aString

	^self newFixtureInstanceVariableNames: aString classVariableNames: ''! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:44:02 am (UTC)'!
newTestCaseFixture

	^self newFixtureClassNamed: #SMMentorSampleTest superclass: TestCase! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
reviewOf: aClass

	^SmalltalkMentorClassReview on: aClass mentor: SmalltalkMentor new! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'support' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
runHeuristicsOf: aReview

	(SmalltalkMentorHeuristicsRun on: aReview) value! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testCategoryNodeLabelShowsTheFailedHeuristicsTotalOfItsMethods

	| classToVerify classReview |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classToVerify compile: 'isNothing ^self == nil' classified: 'comparing'.
	classToVerify compile: 'answer ^42' classified: 'accessing'.
	classReview := self reviewOf: classToVerify.
	self runHeuristicsOf: classReview.
	self
		assert: (self labelsOf: classReview rootNodes second contents)
		equals: #('accessing (0)' 'comparing (3)')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testCategoryShowsAQuestionMarkWhileAnyOfItsMethodsIsWaiting

	| classToVerify classReview categoryNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classToVerify compile: 'isNothing ^self == nil' classified: 'comparing'.
	classReview := self reviewOf: classToVerify.
	categoryNode := classReview rootNodes second contents first.
	categoryNode contents first contents.
	self assert: categoryNode contents first asString equals: 'isNothing (2)'.
	self assert: categoryNode asString equals: 'comparing (?)'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 6:40:12 pm (UTC)'!
testCategorySummaryListsTheMethodsWithErrorsAndTheirHeuristics

	| classToVerify summary |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classToVerify compile: 'answer ^42' classified: 'comparing'.
	summary := review categorySummaryOf: classToVerify category: 'comparing'.
	self assert: (summary includesSubString: 'sameAs:').
	self assert: (summary includesSubString: 'Prefer = over ==').
	self deny: (summary includesSubString: 'answer')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 31/Dec/2026, 12:51:22 am (UTC)'!
testClassCategoryReviewOfARootCategoryIncludesTheClassesOfItsSubcategories

	| subcategoryFixture categoryReview |

	self newFixture.
	subcategoryFixture := self
		newFixtureClassNamed: #SMMentorSubcategoryFixture
		superclass: Object.
	subcategoryFixture category: 'SMMentorFixtures-Subcategory'.
	categoryReview := SmalltalkMentorClassCategoryReview
		on: 'SMMentorFixtures'
		mentor: SmalltalkMentor new.
	self
		assert: (self labelsOf: categoryReview rootNodes)
		equals: #('SMMentorFixture (?)' 'SMMentorSubcategoryFixture (?)')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testClassCategoryReviewShowsTheTotalOfEachClass

	| classToVerify categoryReview classNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	categoryReview := SmalltalkMentorClassCategoryReview
		on: classToVerify category
		mentor: SmalltalkMentor new.
	classNode := categoryReview rootNodes first.
	self assert: classNode asString equals: 'SMMentorFixture (?)'.
	self runHeuristicsOf: categoryReview.
	self
		assert: classNode asString
		equals: 'SMMentorFixture (', classNode failedHeuristicsTotal printString, ')'.
	self assert: classNode failedHeuristicsTotal > 0! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testClassHeuristicsNodeListsAllHeuristicsPassedWhenNoneFails

	| classHeuristicsNode |

	classHeuristicsNode := (self reviewOf: SmalltalkMentorFinding) rootNodes first.
	self assert: classHeuristicsNode kind equals: #classHeuristics.
	self assert: (self labelsOf: classHeuristicsNode contents) equals: #('All heuristics passed').
	self assert: classHeuristicsNode asString equals: 'Class heuristics (0)'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testClassMustBeReferenced

	| findings |

	findings := (ClassIsReferencedHeuristic for: self newFixture) value.
	self assert: findings notEmpty.
	self assert:
		((ClassIsReferencedHeuristic for: SmalltalkMentorFinding) value) isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 25/Sep/2026, 4:42:44 pm (UTC)'!
testClassNamedAbstractIsFlagged

	| classToVerify findings |

	classToVerify := self newFixtureClassNamed: #SMMentorAbstractFixture superclass: Object.
	findings := (NoHierarchyWordInClassNameHeuristic for: classToVerify) value.

	self assert: findings size equals: 1.
	self assert: (findings first title includesSubString: 'SMMentorAbstractFixture')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 25/Sep/2026, 4:42:44 pm (UTC)'!
testClassNamedImplementationOrImplIsFlagged

	| implementationClass implClass |

	implementationClass := self newFixtureClassNamed: #SMMentorFixtureImplementation superclass: Object.
	implClass := self newFixtureClassNamed: #SMMentorFixtureImpl superclass: Object.

	self assert: (NoHierarchyWordInClassNameHeuristic for: implementationClass) value size equals: 1.
	self assert: (NoHierarchyWordInClassNameHeuristic for: implClass) value size equals: 1! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 25/Sep/2026, 4:42:44 pm (UTC)'!
testClassNamedWithAWordThatOnlyStartsLikeAbstractIsNotFlagged

	| classToVerify |

	classToVerify := self newFixtureClassNamed: #SMMentorFixtureImplementer superclass: Object.

	self assert: (NoHierarchyWordInClassNameHeuristic for: classToVerify) value isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:30:51 pm (UTC)'!
testClassReviewListsEachMethodWithItsFailedHeuristicsThenTheLLMReview

	| classToVerify instanceMethodsNode methodNode children |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	instanceMethodsNode := (review rootNodesFor: classToVerify)
		detect: [ :each | each kind = #side ].
	methodNode := instanceMethodsNode contents first contents first.
	self assert: methodNode kind equals: #methodRoot.
	self assert: methodNode label equals: 'sameAs:'.
	children := methodNode contents.
	self assert: children first kind equals: #failedHeuristic.
	self assert: (children first asString includesSubString: 'Prefer = over ==').
	self assert: children last kind equals: #method! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testClassReviewListsOnlyFailingHeuristics

	| classToVerify heuristicRoots |

	classToVerify := self newFixtureWithInstanceVariableNames: 'unusedInstanceVariable'.
	heuristicRoots := (self reviewOf: classToVerify) rootNodes first contents.
	self assert: (heuristicRoots allSatisfy: [ :eachRoot | eachRoot kind = #heuristicRoot ]).
	self deny: (heuristicRoots anySatisfy: [ :eachRoot |
		eachRoot asString includesSubString: '(0)' ]).
	self assert: (heuristicRoots anySatisfy: [ :eachRoot |
		eachRoot asString includesSubString: 'Instance variables' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 10/Sep/2026, 4:31:02 pm (UTC)'!
testClassReviewRefreshesTheMethodNodeWhenItsMethodChanges

	| classToVerify classReview methodNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := SmalltalkMentorClassReview on: classToVerify mentor: SmalltalkMentor new.
	methodNode := (classReview rootNodes detect: [ :each | each kind = #side ])
		contents first contents first.
	self assert: methodNode contents first kind equals: #failedHeuristic.
	classToVerify compile: 'sameAs: anObject ^self = anObject' classified: 'comparing'.
	classReview noteChangeOf: classToVerify -> #sameAs:.
	self assert: methodNode contents first kind equals: #allPassed! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testClassSideSelectorKeepsPrefixWhenUnprefixedNameIsReserved

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify class compile: 'fixtureName ^1' classified: 'accessing'.
	classToVerify class compile: 'fixtureOwner ^2' classified: 'accessing'.
	findings := (RepeatedClassWordHeuristic for: classToVerify) value.
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'fixtureName' ]).
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'fixtureOwner' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testClassVariableMustBeReadAndWritten

	| classToVerify findings |

	classToVerify := self
		newFixtureInstanceVariableNames: ''
		classVariableNames: 'UnusedClassVariable'.
	findings := (ClassVariablesReadAndWrittenHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding editKind = #variable
			and: [ finding editTarget value = 'UnusedClassVariable' ] ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 31/Dec/2026, 1:39:47 am (UTC)'!
testDefaultMethodCategoryOfAClassWithoutMethodsIsNotFlagged

	| classToVerify |

	classToVerify := self newFixture.
	self assert: (classToVerify organization categories includes: ClassOrganizer defaultCategory).
	self assert: (NoEmptyMethodCategoriesHeuristic for: classToVerify) value isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 31/Dec/2026, 1:39:47 am (UTC)'!
testEmptyMethodCategoryIsFlaggedButNotTheDefaultOne

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify class organization addCategory: 'unused protocol'.
	findings := (NoEmptyMethodCategoriesHeuristic for: classToVerify) value.
	self assert: findings size equals: 1.
	self assert: (findings first title includesSubString: 'unused protocol')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testHeuristicsRunProgressGoesFromZeroToOne

	| classToVerify heuristicsRun |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	heuristicsRun := SmalltalkMentorHeuristicsRun on: (self reviewOf: classToVerify).
	self assert: heuristicsRun progress equals: 0.
	heuristicsRun value.
	self assert: heuristicsRun progress equals: 1! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testHeuristicsRunShowsTheTotalOfEveryNode

	| classToVerify classReview rootLabels |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := self reviewOf: classToVerify.
	self runHeuristicsOf: classReview.
	rootLabels := self labelsOf: classReview rootNodes.
	self assert: rootLabels size equals: 3.
	self deny: (rootLabels first includesSubString: '?').
	self assert: rootLabels second equals: 'Instance methods (1)'.
	self assert: rootLabels third equals: 'Class methods (0)'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testHeuristicsRunWithNothingToRunIsComplete

	| classToVerify methodReview |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	methodReview := SmalltalkMentorMethodReview
		on: classToVerify
		selector: #sameAs:
		mentor: SmalltalkMentor new.
	self assert: (SmalltalkMentorHeuristicsRun on: methodReview) progress equals: 1! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 10/Sep/2026, 4:55:11 pm (UTC)'!
testHighlightingIsDisabledWhileTheSourceBeingEditedDiffersFromTheMethod

	| classToVerify browser source |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	source := (classToVerify >> #sameAs:) sourceCode asString.
	browser := SmalltalkMentorHighlightingBrowser
		on: classToVerify -> #sameAs:
		highlighting: { 18 to: 32 }.
	self assert: (browser failureRangesIn: source asText) equals: { 18 to: 32 }.
	self assert: (browser failureRangesIn: (source, ' ') asText) isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testInitializeWithNonAssignmentIsFlagged

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'value'.
	classToVerify compile: 'initializeValue: aValue
	value := aValue.
	self recompute' classified: 'initialization'.
	findings := (OneInitializeMessageHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'does more than assignments' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:20 pm (UTC)'!
testInstanceVariableMustBeReadAndWritten

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'unusedInstanceVariable'.
	findings := (InstanceVariablesReadAndWrittenHeuristic
		for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding editKind = #variable
			and: [ finding editTarget value = 'unusedInstanceVariable' ] ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:20 pm (UTC)'!
testInstanceVariableReadAndWrittenOnlyInSubclassIsNotFlagged

	| superclassToVerify subclass findings |

	superclassToVerify := self newFixtureWithInstanceVariableNames: 'stateUsedInSubclass'.
	subclass := self
		newFixtureClassNamed: #SMMentorFixtureSubclass
		superclass: superclassToVerify.
	subclass compile: 'storeState stateUsedInSubclass := 42' classified: 'accessing'.
	subclass compile: 'state ^stateUsedInSubclass' classified: 'accessing'.
	findings := (InstanceVariablesReadAndWrittenHeuristic
		for: superclassToVerify) value.
	self deny: (findings anySatisfy: [ :finding |
		finding editTarget value = 'stateUsedInSubclass' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testMethodCategoryMustNotBeEmpty

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify organization addCategory: 'unused protocol'.
	findings := (NoEmptyMethodCategoriesHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'unused protocol' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:30:51 pm (UTC)'!
testMethodCategoryReviewListsEachMethodWithItsFailedHeuristicsThenTheLLMReview

	| classToVerify roots methodNode children |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	roots := (SmalltalkMentorMethodCategoryReview
		on: 'comparing'
		of: classToVerify
		mentor: SmalltalkMentor new) buildRootNodes.
	self assert: roots size equals: 1.
	methodNode := roots first.
	self assert: methodNode label equals: 'sameAs:'.
	self assert: methodNode kind equals: #methodRoot.
	children := methodNode contents.
	self assert: children size equals: 2.
	self assert: children first kind equals: #failedHeuristic.
	self assert: (children first asString includesSubString: 'Prefer = over ==').
	self assert: children last kind equals: #method! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testMethodMustBeCategorized

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify compile: 'looseMethod ^1' classified: 'as yet unclassified'.
	findings := (MethodsAreCategorizedHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding editTarget value asString = 'looseMethod' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testMethodMustHaveSenders

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify compile: 'orphanMethodXyz ^42' classified: 'accessing'.
	findings := (MethodsHaveSendersHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding editTarget value asString = 'orphanMethodXyz' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testMethodNodeLabelShowsItsFailedHeuristicsTotal

	| classToVerify categoryReview |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classToVerify compile: 'isNothing ^self == nil' classified: 'comparing'.
	classToVerify compile: 'answer ^42' classified: 'comparing'.
	categoryReview := SmalltalkMentorMethodCategoryReview
		on: 'comparing'
		of: classToVerify
		mentor: SmalltalkMentor new.
	self runHeuristicsOf: categoryReview.
	self
		assert: (self labelsOf: categoryReview rootNodes)
		equals: #('answer (0)' 'isNothing (2)' 'sameAs: (1)')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 2:34:24 am (UTC)'!
testMethodReviewListsAllHeuristicsPassedWhenNoneFails

	| classToVerify roots |

	classToVerify := self newFixture.
	classToVerify compile: 'answer ^42' classified: 'accessing'.
	roots := (SmalltalkMentorMethodReview
		on: classToVerify
		selector: #answer
		mentor: SmalltalkMentor new) buildRootNodes.
	self assert: roots size equals: 2.
	self assert: roots first kind equals: #allPassed.
	self assert: (roots first payload includesSubString: 'No extra parenthesis')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 6:54:38 pm (UTC)'!
testMethodReviewListsOnlyFailingHeuristicsThenTheLLMReview

	| classToVerify roots |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	roots := (SmalltalkMentorMethodReview
		on: classToVerify
		selector: #sameAs:
		mentor: SmalltalkMentor new) buildRootNodes.
	self assert: roots size equals: 2.
	self assert: roots first kind equals: #failedHeuristic.
	self assert: (roots first asString includesSubString: 'Prefer = over ==').
	self deny: roots first hasContents.
	self assert: roots last kind equals: #method! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 10/Sep/2026, 4:31:05 pm (UTC)'!
testMethodReviewRebuildsItsListWhenTheMethodChanges

	| classToVerify methodReview |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	methodReview := SmalltalkMentorMethodReview
		on: classToVerify
		selector: #sameAs:
		mentor: SmalltalkMentor new.
	self assert: methodReview rootNodes first kind equals: #failedHeuristic.
	classToVerify compile: 'sameAs: anObject ^self = anObject' classified: 'comparing'.
	methodReview noteChangeOf: classToVerify -> #sameAs:.
	self assert: methodReview rootNodes first kind equals: #allPassed! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testMultipleInitializeMessagesAreFlagged

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'value'.
	classToVerify compile: 'initialize value := 0' classified: 'initialization'.
	classToVerify compile: 'initializeValue: aValue value := aValue' classified: 'initialization'.
	findings := (OneInitializeMessageHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		(finding title includesSubString: 'multiple initialize messages')
			and: [ finding title includesSubString: '>>initialize' ] ]).
	self assert: (findings anySatisfy: [ :finding |
		(finding title includesSubString: 'multiple initialize messages')
			and: [ finding title includesSubString: '>>initializeValue:' ] ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testMultipleInstanceCreationFunnelsAreFlagged

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'value'.
	classToVerify class
		compile: 'withValue: aValue ^self new initializeValue: aValue'
		classified: 'instance creation'.
	classToVerify class
		compile: 'empty ^self new initializeValue: 0'
		classified: 'instance creation'.
	classToVerify class compile: 'sample ^OrderedCollection new' classified: 'instance creation'.
	findings := (InstanceCreationFunnelHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: '>>withValue:' ]).
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: '>>empty' ]).
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: '>>sample' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testNameRepeatingClassNameWordIsFlagged

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'fixtureName balance'.
	classToVerify compile: 'fixtureBalance ^balance' classified: 'accessing'.
	classToVerify compile: 'balance ^balance' classified: 'accessing'.
	findings := (RepeatedClassWordHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'fixtureName' ]).
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'fixtureBalance' ]).
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: ' - balance' ]).
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: '>>balance' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:29:49 pm (UTC)'!
testNodeKeepsItsLabelWhenItsFailedHeuristicsTotalChanges

	| classToVerify classReview methodNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := SmalltalkMentorClassReview on: classToVerify mentor: SmalltalkMentor new.
	methodNode := (classReview rootNodes detect: [ :each | each kind = #side ])
		contents first contents first.
	self assert: methodNode label equals: 'sameAs:'.
	classToVerify compile: 'sameAs: anObject ^self = anObject' classified: 'comparing'.
	classReview noteChangeOf: classToVerify -> #sameAs:.
	self assert: methodNode label equals: 'sameAs:'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testNodeLabelsShowTheNewTotalWhenAMethodChanges

	| classToVerify classReview instanceMethodsNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := self reviewOf: classToVerify.
	self runHeuristicsOf: classReview.
	instanceMethodsNode := classReview rootNodes second.
	self assert: instanceMethodsNode asString equals: 'Instance methods (1)'.
	classToVerify compile: 'sameAs: anObject ^self = anObject' classified: 'comparing'.
	classReview noteChangeOf: classToVerify -> #sameAs:.
	self assert: instanceMethodsNode asString equals: 'Instance methods (0)'.
	self assert: instanceMethodsNode contents first asString equals: 'comparing (0)'.
	self
		assert: instanceMethodsNode contents first contents first asString
		equals: 'sameAs: (0)'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testNodeWaitingForItsHeuristicsCanNotBeExpanded

	| classToVerify classReview methodNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := self reviewOf: classToVerify.
	methodNode := classReview rootNodes second contents first contents first.
	self deny: methodNode hasContents.
	self runHeuristicsOf: classReview.
	self assert: methodNode hasContents! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testNodesShowAQuestionMarkUntilTheirHeuristicsRun

	| classToVerify classReview categoryNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := self reviewOf: classToVerify.
	self
		assert: (self labelsOf: classReview rootNodes)
		equals: #('Class heuristics (?)' 'Instance methods (?)' 'Class methods (0)').
	categoryNode := classReview rootNodes second contents first.
	self assert: categoryNode asString equals: 'comparing (?)'.
	self assert: categoryNode contents first asString equals: 'sameAs: (?)'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testOverridesDoNotRepeatTheClassName

	| rootClass classToVerify findings |

	rootClass := self newFixtureClassNamed: #SMFixtureRoot superclass: Object.
	rootClass compile: 'fixtureLabel ^1' classified: 'accessing'.
	classToVerify := self
		newFixtureClassNamed: #SMMentorFixtureChild
		superclass: rootClass.
	classToVerify compile: 'fixtureLabel ^2' classified: 'accessing'.
	findings := (RepeatedClassWordHeuristic for: classToVerify) value.
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'fixtureLabel' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 10/Sep/2026, 4:31:23 pm (UTC)'!
testReviewsIgnoreChangesInOtherClasses

	| classToVerify classReview methodNode |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classReview := SmalltalkMentorClassReview on: classToVerify mentor: SmalltalkMentor new.
	methodNode := (classReview rootNodes detect: [ :each | each kind = #side ])
		contents first contents first.
	self assert: methodNode contents first kind equals: #failedHeuristic.
	classToVerify compile: 'sameAs: anObject ^self = anObject' classified: 'comparing'.
	classReview noteChangeOf: Object -> #yourself.
	self assert: methodNode contents first kind equals: #failedHeuristic! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:45:41 pm (UTC)'!
testSelectorWithNonAsciiCharactersRepeatingAClassWordIsFlagged

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify
		compile: 'fixtureVálida: aValue ^aValue' asUnicodeString
		classified: 'accessing'.
	self assert: classToVerify selectors anyOne class equals: UnicodeSymbol.

	findings := (RepeatedClassWordHeuristic for: classToVerify) value.

	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'fixtureV' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testSentMessageMustHaveImplementer

	| classToVerify findings |

	classToVerify := self newFixture.
	classToVerify compile: 'callsMissing ^self zzzNoSuchSelectorXyz' classified: 'accessing'.
	findings := (MessagesHaveImplementersHeuristic for: classToVerify) value.
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'zzzNoSuchSelectorXyz' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testSharedLeafSubclassProtocolMustBeInRoot

	| rootClass firstLeaf secondLeaf findings |

	rootClass := self newFixtureClassNamed: #SMFixtureRoot superclass: Object.
	firstLeaf := self
		newFixtureClassNamed: #SMFixtureFirstLeaf
		superclass: rootClass.
	secondLeaf := self
		newFixtureClassNamed: #SMFixtureSecondLeaf
		superclass: rootClass.
	firstLeaf compile: 'sharedOperation ^1' classified: 'operations'.
	secondLeaf compile: 'sharedOperation ^2' classified: 'operations'.
	firstLeaf compile: 'onlyInOneLeaf ^0' classified: 'operations'.
	findings := (SharedLeafSubclassProtocolHeuristic for: rootClass) value.
	self assert: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'sharedOperation' ]).
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'onlyInOneLeaf' ]).
	rootClass
		compile: 'sharedOperation ^self subclassResponsibility'
		classified: 'operations'.
	findings := (SharedLeafSubclassProtocolHeuristic for: rootClass) value.
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'sharedOperation' ])! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 11:15:53 pm (UTC)'!
testSideNodeLabelShowsTheFailedHeuristicsTotalOfItsCategories

	| classToVerify classReview |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classToVerify compile: 'isNothing ^self == nil' classified: 'testing'.
	classReview := self reviewOf: classToVerify.
	self runHeuristicsOf: classReview.
	self
		assert: (self labelsOf: classReview rootNodes allButFirst)
		equals: #('Instance methods (3)' 'Class methods (0)')! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 6:40:15 pm (UTC)'!
testSideSummaryGroupsTheMethodsWithErrorsByCategory

	| classToVerify summary |

	classToVerify := self newFixture.
	classToVerify compile: 'sameAs: anObject ^self == anObject' classified: 'comparing'.
	classToVerify compile: 'answer ^42' classified: 'accessing'.
	summary := review sideSummaryOf: classToVerify.
	self assert: (summary includesSubString: 'comparing').
	self assert: (summary includesSubString: 'sameAs:').
	self deny: (summary includesSubString: 'accessing').
	self assert: (review sideSummaryOf: classToVerify class) equals: 'All methods pass the heuristics.'! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testSingleAssignmentOnlyInitializeIsNotFlagged

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'value'.
	classToVerify compile: 'initializeValue: aValue value := aValue' classified: 'initialization'.
	findings := (OneInitializeMessageHeuristic for: classToVerify) value.
	self assert: findings isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testSingleInstanceCreationFunnelIsNotFlagged

	| classToVerify findings |

	classToVerify := self newFixtureWithInstanceVariableNames: 'value'.
	classToVerify class
		compile: 'withValue: aValue ^self new initializeValue: aValue'
		classified: 'instance creation'.
	classToVerify class compile: 'empty ^self withValue: 0' classified: 'instance creation'.
	findings := (InstanceCreationFunnelHeuristic for: classToVerify) value.
	self assert: findings isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:02 pm (UTC)'!
testTestCaseIsNotFlaggedAsUnreferenced

	| findings |

	findings := (ClassIsReferencedHeuristic for: self newTestCaseFixture) value.
	self assert: findings isEmpty! !

!SmalltalkMentorFixedHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 1:50:04 pm (UTC)'!
testTestSelectorsDoNotRepeatTheClassName

	| classToVerify findings |

	classToVerify := self newTestCaseFixture.
	classToVerify compile: 'testSomething ^1' classified: 'tests'.
	findings := (RepeatedClassWordHeuristic for: classToVerify) value.
	self deny: (findings anySatisfy: [ :finding |
		finding title includesSubString: 'testSomething' ])! !

!SmalltalkMentorHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 11:41:58 am (UTC)'!
assertHeuristic: heuristicId caughtIn: methodSource fix: aFixBlock

	| reviewAsTestMethod lastProposal caught |

	reviewAsTestMethod := mentor isTestOnlyHeuristic: heuristicId.
	caught := false.
	1 to: 3 do: [ :attempt |
		caught ifFalse: [
			lastProposal := self
				reviewOf: methodSource
				asTestMethod: reviewAsTestMethod.
			caught := self proposal: lastProposal satisfies: aFixBlock orCites: heuristicId ] ].
	self
		assert: caught
		description: (self failureDescriptionFor: heuristicId proposal: lastProposal)! !

!SmalltalkMentorHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 11:42:04 am (UTC)'!
failureDescriptionFor: aHeuristicId proposal: aProposal

	^'Heuristic [', aHeuristicId, '] not caught in 3 Opus runs.', String newLineString,
		'Last suggestion: ', (mentor suggestedSourceOf: aProposal), String newLineString,
		'Last rationale: ', (mentor rationaleOf: aProposal)! !

!SmalltalkMentorHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 11:42:00 am (UTC)'!
proposal: aProposal satisfies: aFixBlock orCites: aHeuristicId

	^(aFixBlock value: (mentor suggestedSourceOf: aProposal))
		or: [ (mentor rationaleOf: aProposal) includesCaseInsensitive: aHeuristicId ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:01:37 am (UTC)'!
provider

	^AnthropicProvider new model: 'claude-opus-4-8'; yourself! !

!SmalltalkMentorHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 11:41:54 am (UTC)'!
reviewOf: methodSource asTestMethod: isTestMethod

	| prompt answer |

	prompt := mentor promptFor: methodSource isTestMethod: isTestMethod.
	answer := self provider completionForMessages: { mentor userMessage: prompt }.
	^mentor parseProposalFrom: answer! !

!SmalltalkMentorHeuristicTest methodsFor: 'running' stamp: 'HAW 9/Sep/2026, 2:01:37 am (UTC)'!
setUp

	mentor := SmalltalkMentor new! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:00 am (UTC)'!
testAvoidBreakingEncapsulation

	self
		assertHeuristic: 'avoid-breaking-encapsulation'
		caughtIn: 'canWithdraw: anAmount from: anAccount
	^anAccount balance >= anAmount'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:03 am (UTC)'!
testAvoidNil

	self
		assertHeuristic: 'avoid-nil'
		caughtIn: 'ownerName
	owner isNil ifTrue: [ ^nil ].
	^owner name'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:17 am (UTC)'!
testAvoidSettersUseSyncWith

	self
		assertHeuristic: 'avoid-setters-use-syncWith'
		caughtIn: 'name: aName
	name := aName'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'syncWith:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:05 am (UTC)'!
testCompleteObjects

	self
		assertHeuristic: 'complete-objects'
		caughtIn: 'createAccount
	| account |
	account := Account new.
	account balance: 0.
	^account'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:08 am (UTC)'!
testErrorMessagesAsClassMethods

	self
		assertHeuristic: 'error-messages-as-class-methods'
		caughtIn: 'withdraw: anAmount
	anAmount > balance ifTrue: [ ^self error: ''Insufficient funds'' ].
	balance := balance - anAmount'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:20 am (UTC)'!
testGetterReturnsCopy

	self
		assertHeuristic: 'getter-returns-copy'
		caughtIn: 'movements
	^movements'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'copy' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:10 am (UTC)'!
testInstanceCreationFormat

	self
		assertHeuristic: 'instance-creation-format'
		caughtIn: 'withOwner: anOwner balance: aBalance
	| account |
	account := self new.
	account setOwner: anOwner balance: aBalance.
	^account'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 19/Aug/2026, 11:24:57 am (UTC)'!
testMethodComplexity

	self
		assertHeuristic: 'method-complexity'
		caughtIn: 'printReport
	| report |
	report := WriteStream on: String new.
	report nextPutAll: self title; nextPut: Character lf.
	report nextPutAll: self author name; nextPut: Character lf.
	report nextPutAll: self date printString; nextPut: Character lf.
	report nextPutAll: self body trimmed; nextPut: Character lf.
	report nextPutAll: self footer name asUppercase.
	^report contents'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 19/Aug/2026, 11:25:04 am (UTC)'!
testMethodDeclarativity

	self
		assertHeuristic: 'method-declarativity'
		caughtIn: 'netPrice
	^(self basePrice * self quantity) - ((self basePrice * self quantity) * self discountRate)'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 7/Sep/2026, 10:14:26 pm (UTC)'!
testMoveHelperMethodsToRightClass

	self
		assertHeuristic: 'move-helper-methods-to-right-class'
		caughtIn: 'descriptionFor: aProduct
	^aProduct name , '' - '' , aProduct price printString'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 20/Aug/2026, 9:41:16 pm (UTC)'!
testNoNilPrecondition

	self
		assertHeuristic: 'no-nil-precondition'
		caughtIn: 'withBalance: aBalance

	self assert: aBalance notNil.

	^self new initializeWithBalance: aBalance'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 20/Aug/2026, 9:41:23 pm (UTC)'!
testNoTypePrecondition

	self
		assertHeuristic: 'no-type-precondition'
		caughtIn: 'withBalance: aBalance

	self assert: (aBalance isKindOf: Number).

	^self new initializeWithBalance: aBalance'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:13 am (UTC)'!
testPreferImmutable

	self
		assertHeuristic: 'prefer-immutable'
		caughtIn: 'balance: aBalance
	balance := aBalance'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:15 am (UTC)'!
testReplaceIfWithPolymorphism

	self
		assertHeuristic: 'replace-if-with-polymorphism'
		caughtIn: 'describe
	type = #savings ifTrue: [ ^''Savings account'' ] ifFalse: [ ^''Checking account'' ]'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'object design heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:23 am (UTC)'!
testValidObjects

	self
		assertHeuristic: 'valid-objects'
		caughtIn: 'withBalance: aBalance
	^self new initializeWithBalance: aBalance'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'assert' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:25 am (UTC)'!
testDenyOverAssertNot

	self
		assertHeuristic: 'deny-over-assert-not'
		caughtIn: 'testNewAccountHasNoMovements
	self assert: account hasMovements not'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'deny:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:18 am (UTC)'!
testExceptionBlockShouldNotHaveAssignment

	self
		assertHeuristic: 'exception-block-should-not-have-assignment'
		caughtIn: 'testWithdrawSignalsError
	| result |
	result := [ account withdraw: 1000 ] on: Error do: [ :e | e ].
	self assert: result isNil'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:20 am (UTC)'!
testExceptionBlockSingleSend

	self
		assertHeuristic: 'exception-block-single-send'
		caughtIn: 'testWithdrawMoreThanBalance
	self should: [ | amount | amount := account balance + 1. account withdraw: amount ] raise: Error withMessageText: ''Insufficient funds'''
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:22 am (UTC)'!
testOneThingPerTest

	self
		assertHeuristic: 'one-thing-per-test'
		caughtIn: 'testAccount
	| account |
	account := Account withBalance: 100.
	self assert: account balance equals: 100.
	account deposit: 50.
	self assert: account balance equals: 150.
	self deny: account isBlocked'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:55 am (UTC)'!
testTestNPrefixPreserved

	self
		assertHeuristic: 'testN-prefix-preserved'
		caughtIn: 'test1
	| account |
	account := Account withBalance: 100.
	self assert: account balance equals: 100'
		fix: [ :suggestedSource |
			(suggestedSource firstNonBlankLine beginsWith: 'test1')
				and: [ suggestedSource firstNonBlankLine size > 5 ] ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:29 am (UTC)'!
testTestNameConvention

	self
		assertHeuristic: 'test-name-convention'
		caughtIn: 'testBalance
	| account |
	account := Account withBalance: 100.
	self assert: account balance equals: 100'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 29/Dec/2026, 3:49:19 pm (UTC)'!
testTestingCollection

	self
		assertHeuristic: 'testing-collection'
		caughtIn: 'testActiveCustomersAreListed
	| activeCustomers |
	activeCustomers := customerBook activeCustomers.
	self assert: (activeCustomers includes: johnLennon).
	self assert: (activeCustomers includes: paulMcCartney)'
		fix: [ :suggestedSource |
			(suggestedSource includesCaseInsensitive: 'size')
				or: [ suggestedSource includesCaseInsensitive: 'equals:' ] ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:27 am (UTC)'!
testTestingForEquality

	self
		assertHeuristic: 'testing-for-equality'
		caughtIn: 'testAddition
	self assert: 3 = (1 + 2)'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'equals:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:30 am (UTC)'!
testTestingForExceptionWithSideEffect

	self
		assertHeuristic: 'testing-for-exception-with-side-effect'
		caughtIn: 'testWithdrawMoreThanBalance
	self should: [ account withdraw: 1000 ] raise: Error'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'withExceptionDo:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'testing heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:33 am (UTC)'!
testTestingForExceptionWithoutSideEffect

	self
		assertHeuristic: 'testing-for-exception-without-side-effect'
		caughtIn: 'testCannotCreateWithNegativeBalance
	[ Account withBalance: -100 ] on: Error do: [ :e | self assert: e messageText = ''Balance must be positive'' ]'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'withMessageText:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'naming heuristics tests' stamp: 'HAW 9/Sep/2026, 2:01:37 am (UTC)'!
testDoNotUseAbbreviatedName

	self
		assertHeuristic: 'do-not-use-abbreviated-name'
		caughtIn: 'calcTotalFor: aColl
	| tot |
	tot := 0.
	aColl do: [ :elem | tot := tot + elem price ].
	^tot'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'naming heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:31 am (UTC)'!
testMessageKeywordsNames

	self
		assertHeuristic: 'message-keywords-names'
		caughtIn: 'DepositAmount: anAmount
	balance := balance + anAmount'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'naming heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:34 am (UTC)'!
testMessageNames

	self
		assertHeuristic: 'message-names'
		caughtIn: 'calc: anAmount
	^balance + anAmount'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'naming heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:52 am (UTC)'!
testNoSetGet

	self
		assertHeuristic: 'no-set-get'
		caughtIn: 'getBalance
	^balance'
		fix: [ :suggestedSource |
			suggestedSource firstNonBlankLine notEmpty
				and: [ (suggestedSource firstNonBlankLine asLowercase beginsWith: 'get') not ] ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'naming heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:35 am (UTC)'!
testParameterPrefix

	self
		assertHeuristic: 'parameter-prefix'
		caughtIn: 'withBalance: balance
	^self new initializeWithBalance: balance'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'aBalance' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'naming heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:36 am (UTC)'!
testVariableNameRevealsRole

	self
		assertHeuristic: 'variable-name-reveals-role'
		caughtIn: 'total
	| aCollection |
	aCollection := self movements.
	^aCollection inject: 0 into: [ :acc :each | acc + each amount ]'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:37 am (UTC)'!
testAndOrOverBooleanOperators

	self
		assertHeuristic: 'and-or-over-&&-||'
		caughtIn: 'isValid
	^(balance > 0) && (owner notNil)'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'and:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:40 am (UTC)'!
testAndOrTakeBlocks

	self
		assertHeuristic: 'and-or-take-blocks'
		caughtIn: 'isValid
	^balance > 0 and: owner notNil'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'and: [' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:42 am (UTC)'!
testIfEmptyOverIsEmptyIfTrue

	self
		assertHeuristic: 'ifEmpty-over-isEmpty-ifTrue'
		caughtIn: 'firstMovementOrDefault
	movements isEmpty ifTrue: [ ^self defaultMovement ].
	^movements first'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'ifEmpty:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:44 am (UTC)'!
testIfNilOverIsNilIfTrue

	self
		assertHeuristic: 'ifNil-over-isNil-ifTrue'
		caughtIn: 'ownerName
	owner isNil ifTrue: [ ^self defaultName ].
	^owner name'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'ifNil:' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:57 am (UTC)'!
testIfTrueIfFalse

	self
		assertHeuristic: 'ifTrue-ifFalse'
		caughtIn: 'label
	^self isBlocked ifFalse: [ ''Active'' ] ifTrue: [ ''Blocked'' ]'
		fix: [ :suggestedSource | | trueIndex falseIndex |
			trueIndex := suggestedSource indexOfCaseInsensitive: 'ifTrue:'.
			falseIndex := suggestedSource indexOfCaseInsensitive: 'ifFalse:'.
			trueIndex > 0 and: [ falseIndex = 0 or: [ trueIndex < falseIndex ] ] ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:46 am (UTC)'!
testIsNilOverEqualNil

	self
		assertHeuristic: 'isNil-over-equal-nil'
		caughtIn: 'hasNoOwner
	^owner = nil'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'isNil' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:39 am (UTC)'!
testPreferEqualOverIdentity

	self
		assertHeuristic: 'prefer-equal-over-identity'
		caughtIn: 'hasSameNameAs: anAccount
	^name == anAccount name'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'boolean heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:41 am (UTC)'!
testRedundantIfTrueCondition

	self
		assertHeuristic: 'redundant-ifTrue-condition'
		caughtIn: 'currentBalance
	self isActive = true ifTrue: [ ^self balance ].
	^0'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'syntax heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:43 am (UTC)'!
testNoExtraParenthesis

	self
		assertHeuristic: 'no-extra-parenthesis'
		caughtIn: 'negatedBalance
	^(self balance) negated'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'collection heuristics tests' stamp: 'HAW 9/Sep/2026, 2:32:49 am (UTC)'!
testIsEmptyOverSizeEqualZero

	self
		assertHeuristic: 'isEmpty-over-size-equal-zero'
		caughtIn: 'hasNoMovements
	^movements size = 0'
		fix: [ :suggestedSource | suggestedSource includesCaseInsensitive: 'isEmpty' ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'aconcagua heuristics tests' stamp: 'HAW 9/Sep/2026, 2:33:46 am (UTC)'!
testDoNotUseAmount

	self
		assertHeuristic: 'do-not-use-amount'
		caughtIn: 'isPositiveBalance
	^balance amount strictlyPositive'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'source code format heuristics tests' stamp: 'HAW 20/Aug/2026, 9:41:47 pm (UTC)'!
testAvoidComments

	self
		assertHeuristic: 'avoid-comments'
		caughtIn: 'fullName

	"Answers the full name concatenating the first and the last name"

	^firstName , '' '' , lastName'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorHeuristicTest methodsFor: 'source code format heuristics tests' stamp: 'HAW 20/Aug/2026, 9:41:29 pm (UTC)'!
testKeywordMessageSendFormat

	self
		assertHeuristic: 'keyword-message-send-format'
		caughtIn: 'callDefineClass

	^client callTool: ''smalltalk_define_class'' with: (self arguments: ''definition'' being: ''Object subclass: #Foo'')'
		fix: [ :suggestedSource | false ]! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'running' stamp: 'HAW 9/Sep/2026, 3:05:05 am (UTC)'!
tearDown

	fixtureSubclass ifNotNil: [ fixtureSubclass removeFromSystem ].
	fixture ifNotNil: [ fixture removeFromSystem ].
	fixtureTestCase ifNotNil: [ fixtureTestCase removeFromSystem ]! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:57:19 pm (UTC)'!
assert: aHeuristicClass flags: aSource

	self assert: (aHeuristicClass flags: aSource compiledIn: self fixture)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:57:26 pm (UTC)'!
assert: aHeuristicClass flagsInClassSide: aSource

	self assert: (aHeuristicClass flags: aSource compiledIn: self fixture class)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:57:42 pm (UTC)'!
assert: aHeuristicClass flagsInTest: aSource

	self assert: (aHeuristicClass flags: aSource compiledIn: self fixtureTestCase)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:25:29 pm (UTC)'!
assert: aString includesSubString: aSubstring

	self assert: (aString includesSubString: aSubstring)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:57:23 pm (UTC)'!
deny: aHeuristicClass flags: aSource

	self deny: (aHeuristicClass flags: aSource compiledIn: self fixture)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:57:28 pm (UTC)'!
deny: aHeuristicClass flagsInClassSide: aSource

	self deny: (aHeuristicClass flags: aSource compiledIn: self fixture class)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:57:44 pm (UTC)'!
deny: aHeuristicClass flagsInTest: aSource

	self deny: (aHeuristicClass flags: aSource compiledIn: self fixtureTestCase)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 2:25:26 pm (UTC)'!
detailOfExplicitClassReferenceIn: aClassOrMetaclass

	| method |

	method := aClassOrMetaclass
		compiledMethodFor: 'makeAnother ^SMMentorMethodFixture new'
		classified: 'fixture'.
	^(SelfOverExplicitClassReferenceHeuristic for: method) finding detail! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 7:25:04 pm (UTC)'!
failureSourcesOf: aHeuristicClass in: aSource

	^self failureSourcesOf: aHeuristicClass in: aSource compiledIn: self fixture! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 7:27:07 pm (UTC)'!
failureSourcesOf: aHeuristicClass in: aSource compiledIn: aClassOrMetaclass

	| method ranges |

	method := aClassOrMetaclass compiledMethodFor: aSource classified: 'fixture'.
	ranges := (aHeuristicClass for: method) failureRanges.
	^(ranges collect: [ :each | aSource copyFrom: each first to: each last ])
		asArray! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 7:27:12 pm (UTC)'!
failureSourcesOf: aHeuristicClass inClassSide: aSource

	^self
		failureSourcesOf: aHeuristicClass
		in: aSource
		compiledIn: self fixture class! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 7:27:10 pm (UTC)'!
failureSourcesOf: aHeuristicClass inTest: aSource

	^self
		failureSourcesOf: aHeuristicClass
		in: aSource
		compiledIn: self fixtureTestCase! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:22:17 pm (UTC)'!
fixture

	^fixture ifNil: [
		fixture := Object subclass: #SMMentorMethodFixture
			instanceVariableNames: 'value other'
			classVariableNames: ''
			poolDictionaries: ''
			category: 'SMMentorFixtures' ]! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 9/Sep/2026, 3:05:03 am (UTC)'!
fixtureSubclass

	^fixtureSubclass ifNil: [
		fixtureSubclass := self fixture subclass: #SMMentorMethodFixtureSubclass
			instanceVariableNames: ''
			classVariableNames: ''
			poolDictionaries: ''
			category: 'SMMentorFixtures' ]! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'support' stamp: 'HAW 8/Sep/2026, 11:50:23 pm (UTC)'!
fixtureTestCase

	^fixtureTestCase ifNil: [
		fixtureTestCase := TestCase subclass: #SMMentorTestCaseFixture
			instanceVariableNames: ''
			classVariableNames: ''
			poolDictionaries: ''
			category: 'SMMentorFixtures' ]! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:23:06 pm (UTC)'!
testAndWithoutBlockIsFlagged

	self assert: AndOrTakeBlocksHeuristic flags: 'isValid ^value > 0 and: other notNil'.
	self deny: AndOrTakeBlocksHeuristic flags: 'isValid ^value > 0 and: [ other notNil ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:17 pm (UTC)'!
testAndWithoutBlockIsHighlighted

	self
		assert: (self failureSourcesOf: AndOrTakeBlocksHeuristic in: 'check ^(value > 1) and: value < 5')
		equals: #('(value > 1) and: value < 5')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:39 pm (UTC)'!
testAssertNotIsFlagged

	self assert: DenyOverAssertNotHeuristic flagsInTest: 'testEmpty self assert: OrderedCollection new notEmpty not'.
	self deny: DenyOverAssertNotHeuristic flagsInTest: 'testEmpty self deny: OrderedCollection new notEmpty'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:25 pm (UTC)'!
testAssertNotIsHighlighted

	self
		assert: (self failureSourcesOf: DenyOverAssertNotHeuristic inTest: 'testIt self assert: 3 isNil not')
		equals: #('3 isNil not')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:37 pm (UTC)'!
testAssertWithEqualIsFlaggedOnlyInTests

	self assert: TestingForEqualityHeuristic flagsInTest: 'testAddition self assert: 3 = (1 + 2)'.
	self deny: TestingForEqualityHeuristic flagsInTest: 'testAddition self assert: 1 + 2 equals: 3'.
	self deny: TestingForEqualityHeuristic flags: 'checkAddition self assert: 3 = (1 + 2)'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:48 pm (UTC)'!
testAssertWithEqualIsHighlighted

	self
		assert: (self failureSourcesOf: TestingForEqualityHeuristic inTest: 'testIt self assert: 1 + 1 = 2')
		equals: #('1 + 1 = 2')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:27:15 pm (UTC)'!
testAssignedFailingSendAndItsNilAssertionAreHighlighted

	| sources |

	sources := self
		failureSourcesOf: ExceptionBlockWithoutAssignmentHeuristic
		inTest: 'testIt | result | self should: [ result := 1 / 0 ] raise: ZeroDivide. self assert: result isNil'.
	self assert: sources equals: #('result := 1 / 0' 'result isNil')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:45 pm (UTC)'!
testAssignedFailingSendIsFlagged

	self assert: ExceptionBlockWithoutAssignmentHeuristic flagsInTest: 'testFails | result | result := [ self error: ''x'' ] on: Error do: [ :error | error ]. self assert: result isNil'.
	self deny: ExceptionBlockWithoutAssignmentHeuristic flagsInTest: 'testFails self should: [ self error: ''x'' ] raise: Error withMessageText: ''x'''! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 29/Dec/2026, 9:53:54 pm (UTC)'!
testAssigningTheArgumentAndAnsweringSomethingElseIsNotASetter

	self
		deny: AvoidSettersHeuristic
		flags: 'value: aValue value := aValue. ^true'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:23:10 pm (UTC)'!
testBooleanOperatorsAreFlagged

	self assert: AndOrOverBooleanOperatorsHeuristic flags: 'isValid ^(value > 0) & (other > 0)'.
	self deny: AndOrOverBooleanOperatorsHeuristic flags: 'isValid ^value > 0 and: [ other > 0 ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:14 pm (UTC)'!
testBooleanOperatorsAreHighlighted

	self
		assert: (self failureSourcesOf: AndOrOverBooleanOperatorsHeuristic in: 'check ^(value > 1) & (value < 5)')
		equals: #('(value > 1) & (value < 5)')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:29:33 pm (UTC)'!
testCascadedEmptyTestIsHighlighted

	self
		assert: (self
			failureSourcesOf: ConditionalOnEmptyTestHeuristic
			in: 'first ^value isEmpty ifTrue: [ 0 ]; yourself')
		equals: #('value isEmpty')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:23:12 pm (UTC)'!
testComparisonWithTrueIsFlagged

	self assert: RedundantIfTrueConditionHeuristic flags: 'current ^self isActive = true ifTrue: [ value ] ifFalse: [ 0 ]'.
	self deny: RedundantIfTrueConditionHeuristic flags: 'current ^self isActive ifTrue: [ value ] ifFalse: [ 0 ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:43 pm (UTC)'!
testComparisonWithTrueIsHighlighted

	self
		assert: (self failureSourcesOf: RedundantIfTrueConditionHeuristic in: 'check ^value = true ifTrue: [ 1 ] ifFalse: [ 2 ]')
		equals: #('value = true')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 6:58:16 pm (UTC)'!
testComparisonsWithNilAreHighlighted

	self
		assert: (self failureSourcesOf: ComparisonWithNilHeuristic in: 'isUnset ^value = nil or: [ nil ~~ other ]')
		equals: #('value = nil' 'nil ~~ other')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:29:33 pm (UTC)'!
testEmptyTestInACascadedConditionalIsFlagged

	self
		assert: ConditionalOnEmptyTestHeuristic
		flags: 'first ^value isEmpty ifTrue: [ 0 ]; yourself'.
	self
		deny: ConditionalOnEmptyTestHeuristic
		flags: 'first ^value ifEmpty: [ 0 ]; yourself'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:20 pm (UTC)'!
testEmptyTestsInConditionalsAreHighlighted

	self
		assert: (self failureSourcesOf: ConditionalOnEmptyTestHeuristic in: 'check value isEmpty ifTrue: [ ^0 ]. ^value notEmpty ifTrue: [ 1 ] ifFalse: [ 2 ]')
		equals: #('value isEmpty' 'value notEmpty')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:29:33 pm (UTC)'!
testEqualNilInACascadeIsFlagged

	self assert: ComparisonWithNilHeuristic flags: 'hasNoOwner ^value = nil; yourself'.
	self deny: ComparisonWithNilHeuristic flags: 'hasNoOwner ^value = other; yourself'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:43:53 pm (UTC)'!
testEqualNilIsFlagged

	self assert: ComparisonWithNilHeuristic flags: 'hasNoOwner ^value = nil'.
	self assert: ComparisonWithNilHeuristic flags: 'hasOwner ^value ~= nil'.
	self deny: ComparisonWithNilHeuristic flags: 'hasNoOwner ^value isNil'.
	self deny: ComparisonWithNilHeuristic flags: 'name ^value ifNil: [ 0 ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:42 pm (UTC)'!
testExceptionBlockWithMoreThanOneSendIsFlagged

	self assert: ExceptionBlockSingleSendHeuristic flagsInTest: 'testFails self should: [ | amount | amount := 1. self error: amount ] raise: Error'.
	self deny: ExceptionBlockSingleSendHeuristic flagsInTest: 'testFails self should: [ self error: ''x'' ] raise: Error'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:29 pm (UTC)'!
testExceptionBlockWithMoreThanOneSendIsHighlighted

	self
		assert: (self failureSourcesOf: ExceptionBlockSingleSendHeuristic inTest: 'testIt self should: [ 1 + 1. 1 / 0 ] raise: ZeroDivide')
		equals: #('[ 1 + 1. 1 / 0 ]')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 2:25:23 pm (UTC)'!
testExplicitClassReferenceDetailSuggestsSelfClassOrSelf

	self
		assert: (self detailOfExplicitClassReferenceIn: self fixture)
		includesSubString: 'as self class.'.
	self
		assert: (self detailOfExplicitClassReferenceIn: self fixture class)
		includesSubString: 'as self.'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 2:24:26 pm (UTC)'!
testExplicitClassReferenceIsFlaggedForSelfOrSelfClass

	self assert: SelfOverExplicitClassReferenceHeuristic flags: 'makeAnother ^SMMentorMethodFixture new'.
	self assert: SelfOverExplicitClassReferenceHeuristic flags: 'makeLater ^[ SMMentorMethodFixture new ]'.
	self assert: SelfOverExplicitClassReferenceHeuristic flagsInClassSide: 'create ^SMMentorMethodFixture new'.
	self deny: SelfOverExplicitClassReferenceHeuristic flags: 'other ^Object new'.
	self deny: SelfOverExplicitClassReferenceHeuristic flags: 'harmless ^42'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:51 pm (UTC)'!
testExplicitClassReferenceIsHighlighted

	self
		assert: (self failureSourcesOf: SelfOverExplicitClassReferenceHeuristic in: 'makeAnother ^SMMentorMethodFixture new')
		equals: #('SMMentorMethodFixture')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:49 pm (UTC)'!
testGetSetAccessorsAreFlaggedButSetUpAndSettleAreNot

	self assert: NoSetGetHeuristic flags: 'getValue ^value'.
	self assert: NoSetGetHeuristic flags: 'setValue: aValue value := aValue'.
	self deny: NoSetGetHeuristic flags: 'value ^value'.
	self deny: NoSetGetHeuristic flags: 'setUp ^value'.
	self deny: NoSetGetHeuristic flags: 'settle ^value'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 2:13:17 am (UTC)'!
testHelperMethodIsFlagged

	self assert: MoveHelperMethodToRightClassHeuristic flags: 'descriptionFor: aProduct ^aProduct name , '' - '' , aProduct price printString'.
	self deny: MoveHelperMethodToRightClassHeuristic flags: 'descriptionFor: aProduct ^self value , aProduct name'.
	self deny: MoveHelperMethodToRightClassHeuristic flags: 'describe: aProduct ^value , aProduct name'.
	self deny: MoveHelperMethodToRightClassHeuristic flags: 'total ^42'.
	self deny: MoveHelperMethodToRightClassHeuristic flagsInClassSide: 'describe: aProduct ^aProduct name'.
	self deny: MoveHelperMethodToRightClassHeuristic flags: 'printOn: aStream aStream nextPutAll: ''fixture'''! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:50:40 pm (UTC)'!
testIdentityComparisonIsFlagged

	self assert: EqualityOverIdentityHeuristic flags: 'sameAs: anObject ^self == anObject'.
	self deny: EqualityOverIdentityHeuristic flags: 'equalTo: anObject ^self = anObject'.
	self deny: EqualityOverIdentityHeuristic flags: 'name ^value ifNil: [ 0 ]'.
	self deny: EqualityOverIdentityHeuristic flags: 'comparisons ^#(== ~~)'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 1/Jan/2027, 10:25:44 pm (UTC)'!
testIdentityComparisonWithSelfIsAllowedWhenDefiningEqual

	self
		deny: EqualityOverIdentityHeuristic
		flags: '= anObject ^self == anObject or: [ value = anObject value ]'.
	self
		deny: EqualityOverIdentityHeuristic
		flags: '= anObject anObject == self ifTrue: [ ^true ]. ^value = anObject value'.
	self
		deny: EqualityOverIdentityHeuristic
		flags: '= anObject ^self == anObject; yourself'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 1/Jan/2027, 10:25:44 pm (UTC)'!
testIdentityComparisonWithoutSelfIsFlaggedWhenDefiningEqual

	self
		assert: EqualityOverIdentityHeuristic
		flags: '= anObject ^value == anObject value'.
	self
		assert: EqualityOverIdentityHeuristic
		flags: '= anObject ^self ~~ anObject'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 6:58:13 pm (UTC)'!
testIdentityComparisonsAreHighlighted

	self
		assert: (self failureSourcesOf: EqualityOverIdentityHeuristic in: 'sameAs: anObject ^self == anObject')
		equals: #('self == anObject').
	self
		assert: (self failureSourcesOf: EqualityOverIdentityHeuristic in: 'equalTo: anObject ^self = anObject')
		equals: #()! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:23:08 pm (UTC)'!
testIfFalseIfTrueIsFlagged

	self assert: IfTrueIfFalseOrderHeuristic flags: 'label ^self isEmpty ifFalse: [ ''a'' ] ifTrue: [ ''b'' ]'.
	self deny: IfTrueIfFalseOrderHeuristic flags: 'label ^self isEmpty ifTrue: [ ''b'' ] ifFalse: [ ''a'' ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:34 pm (UTC)'!
testIfFalseIfTrueIsHighlighted

	self
		assert: (self failureSourcesOf: IfTrueIfFalseOrderHeuristic in: 'check ^value > 1 ifFalse: [ 0 ] ifTrue: [ 1 ]')
		equals: #('value > 1 ifFalse: [ 0 ] ifTrue: [ 1 ]')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:23:02 pm (UTC)'!
testInstanceCreationNotFollowingTheFormatIsFlagged

	self assert: InstanceCreationFormatHeuristic flagsInClassSide: 'withValue: aValue | instance | instance := self new. instance value: aValue. ^instance'.
	self deny: InstanceCreationFormatHeuristic flagsInClassSide: 'withValue: aValue self assertIsValid: aValue. ^self new initializeValue: aValue'.
	self deny: InstanceCreationFormatHeuristic flagsInClassSide: 'current ^Smalltalk at: #SMMentorMethodFixture ifAbsent: [ self new ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:44:02 pm (UTC)'!
testIsEmptyIfTrueIsFlagged

	self assert: ConditionalOnEmptyTestHeuristic flags: 'first ^value isEmpty ifTrue: [ 0 ] ifFalse: [ value first ]'.
	self deny: ConditionalOnEmptyTestHeuristic flags: 'first ^value ifEmpty: [ 0 ] ifNotEmpty: [ value first ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:43:59 pm (UTC)'!
testIsNilIfTrueIsFlagged

	self assert: ConditionalOnNilTestHeuristic flags: 'name ^value isNil ifTrue: [ ''none'' ] ifFalse: [ value ]'.
	self deny: ConditionalOnNilTestHeuristic flags: 'name ^value ifNil: [ ''none'' ]'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:27:17 pm (UTC)'!
testLongKeywordLinesAreHighlighted

	| longLine source |

	longLine := '	self assert: value equals: other description: ''short'' resumable: true onFailure: [ value ] ok: 1'.
	source := 'check', String newLineString, longLine, String newLineString, '	^value'.
	self
		assert: (self failureSourcesOf: KeywordMessageSendFormatHeuristic in: source)
		equals: { longLine }! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 2:23:08 am (UTC)'!
testLongKeywordSendOnOneLineIsFlagged

	self assert: KeywordMessageSendFormatHeuristic flags: 'callIt
	^self value withFirstArgument: self other withSecondArgument: self value withThirdArgument: self other'.
	self deny: KeywordMessageSendFormatHeuristic flags: 'callIt
	^self value
		withFirstArgument: self other
		withSecondArgument: self value
		withThirdArgument: self other'.
	self deny: KeywordMessageSendFormatHeuristic flags: 'withFirstArgument: aFirst withSecondArgument: aSecond withThirdArgument: aThird withFourthArgument: aFourth
	^aFirst'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:58 pm (UTC)'!
testMethodWithMoreThanTenSendsIsFlagged

	self assert: MethodComplexityHeuristic flags: 'report ^self value size + self other size + self value size + self other size + self value size + self other size'.
	self deny: MethodComplexityHeuristic flags: 'report ^self value size'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:51 pm (UTC)'!
testNilPreconditionIsFlaggedOnlyInClassSide

	self assert: NoNilPreconditionHeuristic flagsInClassSide: 'withValue: aValue self assert: aValue notNil. ^self new'.
	self deny: NoNilPreconditionHeuristic flagsInClassSide: 'withValue: aValue self assert: aValue > 0. ^self new'.
	self deny: NoNilPreconditionHeuristic flags: 'checkValue self assert: value notNil'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:37 pm (UTC)'!
testNilPreconditionIsHighlighted

	self
		assert: (self failureSourcesOf: NoNilPreconditionHeuristic inClassSide: 'withValue: aValue self assert: aValue notNil. ^self new')
		equals: #('aValue notNil')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:29:33 pm (UTC)'!
testNilTestInACascadedConditionalIsFlagged

	self
		assert: ConditionalOnNilTestHeuristic
		flags: 'first ^value isNil ifTrue: [ 0 ]; yourself'.
	self
		deny: ConditionalOnNilTestHeuristic
		flags: 'first ^value ifNil: [ 0 ]; yourself'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:23 pm (UTC)'!
testNilTestsInConditionalsAreHighlighted

	self
		assert: (self failureSourcesOf: ConditionalOnNilTestHeuristic in: 'check ^value isNil ifTrue: [ 0 ] ifFalse: [ value ]')
		equals: #('value isNil')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 1/Jan/2027, 10:25:45 pm (UTC)'!
testOnlyTheIdentityComparisonWithoutSelfIsHighlightedWhenDefiningEqual

	self
		assert: (self
			failureSourcesOf: EqualityOverIdentityHeuristic
			in: '= anObject ^self == anObject or: [ value == anObject value ]')
		equals: #('value == anObject value')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 3:05:07 am (UTC)'!
testPolymorphicDefaultOverriddenInSubclassIsNotAHelper

	self fixtureSubclass compile: 'isSpecial: anObject ^true' classified: 'fixture'.
	self deny: MoveHelperMethodToRightClassHeuristic flags: 'isSpecial: anObject ^false'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 6:51:52 am (UTC)'!
testQuotedSymbolLiteralIsNotConfusedWithCode

	self deny: EqualityOverIdentityHeuristic flags: 'identitySelector ^#''=='''.
	self deny: IfTrueIfFalseOrderHeuristic flags: 'blockOpener ^#''['''! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 29/Dec/2026, 9:53:54 pm (UTC)'!
testSetterIsFlagged

	self assert: AvoidSettersHeuristic flags: 'value: aValue value := aValue'.
	self deny: AvoidSettersHeuristic flags: 'value ^value'.
	self deny: AvoidSettersHeuristic flags: 'syncWith: anInstance value := anInstance value'.
	self deny: AvoidSettersHeuristic flags: 'initializeValue: aValue value := aValue'.
	self deny: AvoidSettersHeuristic flags: 'other: aValue value := aValue'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 29/Dec/2026, 9:53:54 pm (UTC)'!
testSetterOfAClassInstanceVariableIsFlagged

	self fixture class addInstVarName: 'registry'.

	self
		assert: AvoidSettersHeuristic
		flagsInClassSide: 'registry: aRegistry registry := aRegistry'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 29/Dec/2026, 9:53:54 pm (UTC)'!
testSetterOfAnInheritedInstanceVariableIsFlagged

	self assert: (AvoidSettersHeuristic
		flags: 'value: aValue value := aValue'
		compiledIn: self fixtureSubclass)! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 10:29:33 pm (UTC)'!
testSizeEqualZeroInACascadeIsFlagged

	self assert: SizeComparedWithZeroHeuristic flags: 'hasNoElements ^value size = 0; yourself'.
	self deny: SizeComparedWithZeroHeuristic flags: 'hasNoElements ^value isEmpty; yourself'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:43:55 pm (UTC)'!
testSizeEqualZeroIsFlagged

	self assert: SizeComparedWithZeroHeuristic flags: 'hasNone ^value size = 0'.
	self deny: SizeComparedWithZeroHeuristic flags: 'hasNone ^value isEmpty'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:46 pm (UTC)'!
testSizeEqualZeroIsHighlighted

	self
		assert: (self failureSourcesOf: SizeComparedWithZeroHeuristic in: 'check ^value size = 0')
		equals: #('value size = 0')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:54 pm (UTC)'!
testTypePreconditionIsFlagged

	self assert: NoTypePreconditionHeuristic flagsInClassSide: 'withValue: aValue self assert: (aValue isKindOf: Number). ^self new'.
	self deny: NoTypePreconditionHeuristic flagsInClassSide: 'withValue: aValue self assert: aValue > 0. ^self new'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:40 pm (UTC)'!
testTypePreconditionIsHighlighted

	self
		assert: (self failureSourcesOf: NoTypePreconditionHeuristic inClassSide: 'withValue: aValue self assert: (aValue isKindOf: Integer). ^self new')
		equals: #('(aValue isKindOf: Integer)')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:33:10 pm (UTC)'!
testUnnecessaryParenthesisIsFlagged

	self assert: NoExtraParenthesisHeuristic flags: 'valueSize ^(self value) size'.
	self deny: NoExtraParenthesisHeuristic flags: 'valueSize ^self value size'.
	self deny: NoExtraParenthesisHeuristic flags: 'total ^2 * (value + 1)'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:24:04 pm (UTC)'!
testUnusedAndWriteOnlyTemporariesAreFlaggedButUsedAndCapturedAreNot

	self assert: NoUnusedTemporariesHeuristic flags: 'withTemporaries | reallyUnused | ^1'.
	self assert: NoUnusedTemporariesHeuristic flags: 'withTemporaries | writeOnly | writeOnly := 2. ^1'.
	self deny: NoUnusedTemporariesHeuristic flags: 'withTemporaries | used | used := 1. ^used'.
	self deny: NoUnusedTemporariesHeuristic flags: 'withCapture | shared | [ shared := 5 ] value. ^shared'.
	self deny: NoUnusedTemporariesHeuristic flags: 'plain ^42'! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:25:54 pm (UTC)'!
testUnusedTemporariesAreHighlightedWhereDeclaredAndAssigned

	self
		assert: (self failureSourcesOf: NoUnusedTemporariesHeuristic in: 'withTemporaries | used reallyUnused writeOnly | writeOnly := 2. used := 1. ^used')
		equals: #('reallyUnused' 'writeOnly' 'writeOnly')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 9/Sep/2026, 7:26:51 pm (UTC)'!
testUnusedTemporariesDetailNamesEachOfThem

	| method detail |

	method := self fixture
		compiledMethodFor: 'withTemporaries | used reallyUnused writeOnly | writeOnly := 2. used := 1. ^used'
		classified: 'fixture'.
	detail := (NoUnusedTemporariesHeuristic for: method) failureDetail.
	self assert: (detail includesSubString: 'reallyUnused is declared but never used').
	self assert: (detail includesSubString: 'writeOnly is assigned but never read').
	self deny: (detail includesSubString: ' used is')! !

!SmalltalkMentorMethodHeuristicTest methodsFor: 'tests' stamp: 'HAW 8/Sep/2026, 11:22:47 pm (UTC)'!
testUppercaseKeywordIsFlagged

	self assert: MessageKeywordsLowercaseHeuristic flags: 'DepositAmount: anAmount ^anAmount'.
	self deny: MessageKeywordsLowercaseHeuristic flags: 'deposit: anAmount ^anAmount'! !

!Behavior methodsFor: '*SmalltalkMentorTests' stamp: 'HAW 8/Sep/2026, 11:50:31 pm (UTC)'!
compiledMethodFor: aSource classified: aCategory

	^self >> (self compile: aSource classified: aCategory)! !

!CharacterSequence methodsFor: '*SmalltalkMentorTests' stamp: 'HAW 9/Sep/2026, 3:08:16 am (UTC)'!
firstNonBlankLine

	^(self lines detect: [ :each | each withBlanksTrimmed notEmpty ] ifNone: [ '' ])
		withBlanksTrimmed! !

!CharacterSequence methodsFor: '*SmalltalkMentorTests' stamp: 'HAW 9/Sep/2026, 2:31:46 am (UTC)'!
includesCaseInsensitive: aSubstring

	^self asLowercase includesSubString: aSubstring asLowercase! !

!CharacterSequence methodsFor: '*SmalltalkMentorTests' stamp: 'HAW 9/Sep/2026, 2:31:49 am (UTC)'!
indexOfCaseInsensitive: aSubstring

	^self asLowercase findString: aSubstring asLowercase! !

!SmalltalkMethodHeuristic class methodsFor: '*SmalltalkMentorTests' stamp: 'HAW 8/Sep/2026, 11:59:46 pm (UTC)'!
flags: aSource compiledIn: aClassOrMetaclass

	| method |

	method := aClassOrMetaclass compiledMethodFor: aSource classified: 'fixture'.
	^(self for: method) value notEmpty! !
