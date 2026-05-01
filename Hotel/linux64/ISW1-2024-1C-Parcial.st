!classDefinition: #FloorTest category: #'ISW1-2024-1C-Parcial'!
TestCase subclass: #FloorTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2024-1C-Parcial'!

!FloorTest methodsFor: 'testing'!
test01CannotCreateFloorWithoutRooms
	self
		should: [
			self
				createFloorWith: 0
				and: self defaultPriceList ]
		raise: Error - MessageNotUnderstood
		withMessageText: Floor numberOfRoomsMustBePositiveErrorDescription.! !

!FloorTest methodsFor: 'testing'!
test02CannotCreateFloorWithNoIntergerNumberOfRooms
	self
		should: [
			self
				createFloorWith: 1.5
				and: self defaultPriceList ]
		raise: Error - MessageNotUnderstood
		withMessageText: Floor numberOfRoomsMustBeIntegerErrorDescription.! !

!FloorTest methodsFor: 'testing'!
test03CannotCreateFloorWithoutPrices
	self
		should: [
			self
				createFloorWith: 10
				and: Dictionary new ]
		raise: Error - MessageNotUnderstood
		withMessageText: Floor pricesListCannotBeEmptyErrorDescription.! !

!FloorTest methodsFor: 'testing'!
test04WhenAFloorIsCreatedAllTheRoomsAreAvailable
	| temp1 |
	temp1 := self
		createFloorWith: 10
		and: self defaultPriceList.
	self assert: temp1 isAvailable.
	self
		assert: 0
		equals: temp1 totalRoomsOccupied.
	self
		assert: 0
		equals: temp1 totalRoomsReserved.! !

!FloorTest methodsFor: 'testing'!
test05WhenAFloorReceivesAGuestInARoomReducesTheAvailableRoomsByOneAndIncreaseOccupiedByOne
	| temp1 temp2 |
	temp2 := 10.
	temp1 := self
		createFloorWith: temp2
		and: self defaultPriceList.
	(temp1 rooms at: 1) receive: self guestTypeVacation.
	self
		assert: temp2 - 1
		equals: temp1 totalRoomsAvailable.
	self
		assert: 1
		equals: temp1 totalRoomsOccupied.
	self
		assert: 0
		equals: temp1 totalRoomsReserved.! !

!FloorTest methodsFor: 'testing'!
test06WhenAFloorReceivesOnReservationAGuestInARoomKeepsTheAvailableRoomsAndOccupiedAndReducesTheReservedByOne
	| temp1 temp2 temp3 temp4 temp5 |
	temp2 := 10.
	temp1 := self
		createFloorWith: temp2
		and: self defaultPriceList.
	(temp1 rooms at: 1) reserve.
	temp3 := temp1 totalRoomsAvailable.
	temp4 := temp1 totalRoomsOccupied.
	temp5 := temp1 totalRoomsReserved.
	(temp1 rooms at: 1) receiveWithReservation: self guestTypeVacation.
	self
		assert: temp3
		equals: temp1 totalRoomsAvailable.
	self
		assert: temp4
		equals: temp1 totalRoomsOccupied.
	self
		assert: temp5 - 1
		equals: temp1 totalRoomsReserved.! !

!FloorTest methodsFor: 'testing'!
test07WhenARoomIsReservedTheFloorAvailableRoomsReducesByOneAndIncreaseReservedAndOccupiedByOne
	| temp1 temp2 |
	temp2 := 10.
	temp1 := self
		createFloorWith: temp2
		and: self defaultPriceList.
	(temp1 rooms at: 1) reserve.
	self
		assert: temp2 - 1
		equals: temp1 totalRoomsAvailable.
	self
		assert: 1
		equals: temp1 totalRoomsOccupied.
	self
		assert: 1
		equals: temp1 totalRoomsReserved.! !

!FloorTest methodsFor: 'testing'!
test08TotalProfitShouldBeTheSumOfOccupiedRoomsProfits
	| temp1 temp2 |
	temp2 := 10.
	temp1 := self
		createFloorWith: temp2
		and: self defaultPriceList.
	(temp1 rooms at: 1) receive: self guestTypeVacation.
	(temp1 rooms at: 2) receive: self guestTypeConference.
	(temp1 rooms at: 3) reserve.
	self
		assert: 100 * peso + (200 * peso) + (50 * peso)
		equals: temp1 totalProfits.! !

!FloorTest methodsFor: 'testing'!
test09TotalLossesShouldBeTheSumOfAvailableRoomsLosses
	| temp1 temp2 |
	temp2 := 10.
	temp1 := self
		createFloorWith: temp2
		and: self defaultPriceList.
	(temp1 rooms at: 1) receive: self guestTypeVacation.
	(temp1 rooms at: 2) receive: self guestTypeConference.
	(temp1 rooms at: 3) reserve.
	self
		assert: 200 * peso * 7
		equals: temp1 totalLosses.! !


!FloorTest methodsFor: 'create'!
createFloorWith: arg1 and: arg2
	| temp3 |
	temp3 := Floor
		numberOfRooms: arg1
		prices: arg2.
	^ temp3.! !

!FloorTest methodsFor: 'create'!
defaultPriceList
	^ Dictionary new
		
			at: self guestTypeVacation
			put: 100 * peso;
		
			at: self guestTypeConference
			put: 200 * peso;
		yourself.! !

!FloorTest methodsFor: 'create'!
guestTypeConference
	^ #conferenceGuest.! !

!FloorTest methodsFor: 'create'!
guestTypeVacation
	^ #vacationGuest.! !


!classDefinition: #HotelTest category: #'ISW1-2024-1C-Parcial'!
TestCase subclass: #HotelTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2024-1C-Parcial'!

!HotelTest methodsFor: 'testing'!
test01CannotCreateHotelWithoutFloors
	self
		should: [ Hotel floors: OrderedCollection new ]
		raise: Error - MessageNotUnderstood
		withMessageText: Hotel noFloorsErrorDescription.! !

!HotelTest methodsFor: 'testing'!
test02NewHotelsAreEmpty
	| temp1 |
	temp1 := self createHotel.
	self assert: temp1 isEmpty.! !

!HotelTest methodsFor: 'testing'!
test03HotelCanReceiveATypeOfGuestInRoomAtFloor
	| temp1 |
	temp1 := self createHotel.
	self
		assert: temp1 totalRooms
		equals: temp1 totalRoomsAvailable.
	temp1
		receive: self guestTypeVacation
		atFloor: 1
		atRoom: 2.
	self
		assert: temp1 totalRooms - 1
		equals: temp1 totalRoomsAvailable.
	self
		assert: 0
		equals: temp1 totalRoomsReserved.
	self
		assert: 1
		equals: temp1 totalRoomsOccupied.! !

!HotelTest methodsFor: 'testing'!
test04HotelCanTakeAReservationForARoomAtFloor
	| temp1 |
	temp1 := self createHotel.
	self
		assert: temp1 totalRooms
		equals: temp1 totalRoomsAvailable.
	temp1
		reserveRoom: 2
		atFloor: 1.
	self
		assert: temp1 totalRooms - 1
		equals: temp1 totalRoomsAvailable.
	self
		assert: 1
		equals: temp1 totalRoomsReserved.
	self
		assert: 1
		equals: temp1 totalRoomsOccupied.! !

!HotelTest methodsFor: 'testing'!
test05HotelCanReceiveWithReservationATypeOfGuestInRoomAtFloor
	| temp1 |
	temp1 := self createHotel.
	self
		assert: temp1 totalRooms
		equals: temp1 totalRoomsAvailable.
	temp1
		reserveRoom: 2
		atFloor: 1.
	temp1
		receiveWithReservation: self guestTypeVacation
		atFloor: 1
		atRoom: 2.
	self
		assert: temp1 totalRooms - 1
		equals: temp1 totalRoomsAvailable.
	self
		assert: 0
		equals: temp1 totalRoomsReserved.
	self
		assert: 1
		equals: temp1 totalRoomsOccupied.! !

!HotelTest methodsFor: 'testing'!
test06HotelCannotReceiveWithReservationWithoutPreviousReservation
	| temp1 |
	temp1 := self createHotel.
	self
		assert: temp1 totalRooms
		equals: temp1 totalRoomsAvailable.
	self
		should: [
			temp1
				receiveWithReservation: self guestTypeVacation
				atFloor: 1
				atRoom: 2 ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm2_2 |
			self
				assert: Room roomIsNotReservedErrorDescription
				equals: argm2_2 messageText.
			self
				assert: temp1 totalRooms
				equals: temp1 totalRoomsAvailable.
			self
				assert: 0
				equals: temp1 totalRoomsReserved.
			self
				assert: 0
				equals: temp1 totalRoomsOccupied ].! !

!HotelTest methodsFor: 'testing'!
test07HotelProfitsAreTheSumOfEachFloorProfits
	| temp1 temp2 temp3 temp4 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp4 := OrderedCollection
		with: temp2
		with: temp3.
	temp1 := Hotel floors: temp4.
	temp1
		receive: self guestTypeVacation
		atFloor: 1
		atRoom: 1.
	temp1
		receive: self guestTypeConference
		atFloor: 2
		atRoom: 1.
	self
		assert: temp2 totalProfits + temp3 totalProfits
		equals: temp1 totalProfits.! !

!HotelTest methodsFor: 'testing'!
test08HotelLossesAreTheSumOfEachFloorLosses
	| temp1 temp2 temp3 temp4 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp4 := OrderedCollection
		with: temp2
		with: temp3.
	temp1 := Hotel floors: temp4.
	temp1
		receive: self guestTypeVacation
		atFloor: 1
		atRoom: 1.
	temp1
		receive: self guestTypeConference
		atFloor: 2
		atRoom: 1.
	temp1
		reserveRoom: 4
		atFloor: 1.
	temp1
		reserveRoom: 2
		atFloor: 2.
	self
		assert: temp2 totalLosses + temp3 totalLosses
		equals: temp1 totalLosses.! !

!HotelTest methodsFor: 'testing'!
test09HotelCannotReserveANonexistentRoom
	| temp1 temp2 temp3 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := OrderedCollection with: temp2.
	temp1 := Hotel floors: temp3.
	self
		should: [
			temp1
				reserveRoom: 42
				atFloor: 1 ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm3_4 |
			self
				assert: Hotel roomNumberDoesNotExistErrorDescription
				equals: argm3_4 messageText.
			self
				assert: temp1 totalRooms
				equals: temp1 totalRoomsAvailable.
			self
				assert: 0
				equals: temp1 totalRoomsReserved.
			self
				assert: 0
				equals: temp1 totalRoomsOccupied ].! !

!HotelTest methodsFor: 'testing'!
test10HotelCannotReserveANonexistentFloor
	| temp1 temp2 temp3 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := OrderedCollection with: temp2.
	temp1 := Hotel floors: temp3.
	self
		should: [
			temp1
				reserveRoom: 1
				atFloor: 42 ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm3_4 |
			self
				assert: Hotel floorNumberDoesNotExistErrorDescription
				equals: argm3_4 messageText.
			self
				assert: temp1 totalRooms
				equals: temp1 totalRoomsAvailable.
			self
				assert: 0
				equals: temp1 totalRoomsReserved.
			self
				assert: 0
				equals: temp1 totalRoomsOccupied ].! !

!HotelTest methodsFor: 'testing'!
test11HotelCannotReceiveAtNonexistentRoom
	| temp1 temp2 temp3 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := OrderedCollection with: temp2.
	temp1 := Hotel new floors: temp3.
	self
		should: [
			temp1
				receive: self guestTypeVacation
				atFloor: 1
				atRoom: 42 ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm3_4 |
			self
				assert: Hotel roomNumberDoesNotExistErrorDescription
				equals: argm3_4 messageText.
			self
				assert: temp1 totalRooms
				equals: temp1 totalRoomsAvailable.
			self
				assert: 0
				equals: temp1 totalRoomsReserved.
			self
				assert: 0
				equals: temp1 totalRoomsOccupied ].! !

!HotelTest methodsFor: 'testing'!
test12HotelCannotReceiveAtNonexistentFloor
	| temp1 temp2 temp3 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := OrderedCollection with: temp2.
	temp1 := Hotel new floors: temp3.
	self
		should: [
			temp1
				receive: self guestTypeVacation
				atFloor: 42
				atRoom: 1 ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm3_4 |
			self
				assert: Hotel floorNumberDoesNotExistErrorDescription
				equals: argm3_4 messageText.
			self
				assert: temp1 totalRooms
				equals: temp1 totalRoomsAvailable.
			self
				assert: 0
				equals: temp1 totalRoomsReserved.
			self
				assert: 0
				equals: temp1 totalRoomsOccupied ].! !

!HotelTest methodsFor: 'testing'!
test13HotelCannotReceiveWithReservationAtNonexistentRoom
	| temp1 temp2 temp3 |
	temp2 := self
		createFloorWith: 10
		and: self defaultPriceList.
	temp3 := OrderedCollection with: temp2.
	temp1 := Hotel new floors: temp3.
	temp1
		reserveRoom: 1
		atFloor: 1.
	self
		should: [
			temp1
				receiveWithReservation: self guestTypeVacation
				atFloor: 1
				atRoom: 42 ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm4_4 |
			self
				assert: Hotel roomNumberDoesNotExistErrorDescription
				equals: argm4_4 messageText.
			self
				assert: temp1 totalRooms - 1
				equals: temp1 totalRoomsAvailable.
			self
				assert: 1
				equals: temp1 totalRoomsReserved.
			self
				assert: 1
				equals: temp1 totalRoomsOccupied ].! !


!HotelTest methodsFor: 'create'!
createFloorWith: arg1 and: arg2
	| temp3 |
	temp3 := Floor
		numberOfRooms: arg1
		prices: arg2.
	^ temp3.! !

!HotelTest methodsFor: 'create'!
createHotel
	^ Hotel floors:
		(OrderedCollection
			with:
				(self
					createFloorWith: 10
					and: self defaultPriceList)
			with:
				(self
					createFloorWith: 1
					and: self defaultPriceList)).! !

!HotelTest methodsFor: 'create'!
defaultPriceList
	^ Dictionary new
		
			at: self guestTypeVacation
			put: self minPriceInList;
		
			at: self guestTypeConference
			put: self maxPriceInList;
		yourself.! !

!HotelTest methodsFor: 'create'!
guestTypeConference
	^ #conferenceGuest.! !

!HotelTest methodsFor: 'create'!
guestTypeVacation
	^ #vacationGuest.! !

!HotelTest methodsFor: 'create'!
maxPriceInList
	^ 200 * peso.! !

!HotelTest methodsFor: 'create'!
minPriceInList
	^ 100 * peso.! !


!classDefinition: #RoomTest category: #'ISW1-2024-1C-Parcial'!
TestCase subclass: #RoomTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2024-1C-Parcial'!

!RoomTest methodsFor: 'testing'!
test01NewRoomsAreAvailable
	| temp1 |
	temp1 := Room new.
	self assert: temp1 isAvailable.
	self deny: temp1 isOccupied.
	self deny: temp1 isReserved.! !

!RoomTest methodsFor: 'testing'!
test02ReceivingAGuestMakesTheRoomOccupied
	| temp1 |
	temp1 := Room new.
	temp1 receive: self guestTypeVacation.
	self assert: temp1 isOccupied.
	self deny: temp1 isAvailable.
	self deny: temp1 isReserved.! !

!RoomTest methodsFor: 'testing'!
test03ReservingARoomMakesTheRoomReservedAndOccupied
	| temp1 |
	temp1 := Room new.
	temp1 reserve.
	self assert: temp1 isReserved.
	self assert: temp1 isOccupied.
	self deny: temp1 isAvailable.! !

!RoomTest methodsFor: 'testing'!
test04CannotReceiveAGuestInAOccupiedRoom
	| temp1 |
	temp1 := Room new.
	temp1 receive: self guestTypeVacation.
	self
		should: [ temp1 receive: self guestTypeVacation ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm2_2 |
			self
				assert: Room roomIsNotEmptyErrorDescription
				equals: argm2_2 messageText.
			self assert: temp1 isOccupied.
			self deny: temp1 isAvailable.
			self deny: temp1 isReserved ].! !

!RoomTest methodsFor: 'testing'!
test05CannotReceiveAGuestInAReservedRoom
	| temp1 |
	temp1 := Room new.
	temp1 reserve.
	self
		should: [ temp1 receive: self guestTypeVacation ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm2_2 |
			self
				assert: Room roomIsNotEmptyErrorDescription
				equals: argm2_2 messageText.
			self assert: temp1 isReserved.
			self assert: temp1 isOccupied.
			self deny: temp1 isAvailable ].! !

!RoomTest methodsFor: 'testing'!
test06ReceivingOnReservationMakesTheRoomOccupied
	| temp1 |
	temp1 := Room new.
	temp1 reserve.
	temp1 receiveWithReservation: self guestTypeVacation.
	self assert: temp1 isOccupied.
	self deny: temp1 isReserved.
	self deny: temp1 isAvailable.! !

!RoomTest methodsFor: 'testing'!
test07CannotReceiveOnReservationAnAvailableRoom
	| temp1 |
	temp1 := Room new.
	self
		should: [ temp1 receiveWithReservation: self guestTypeVacation ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm1_2 |
			self
				assert: Room roomIsNotReservedErrorDescription
				equals: argm1_2 messageText.
			self assert: temp1 isAvailable.
			self deny: temp1 isReserved.
			self deny: temp1 isOccupied ].! !

!RoomTest methodsFor: 'testing'!
test08CannotReceiveOnReservationAnOccupiedRoom
	| temp1 |
	temp1 := Room new.
	temp1 receive: self guestTypeVacation.
	self
		should: [ temp1 receiveWithReservation: self guestTypeVacation ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm2_2 |
			self
				assert: Room roomIsNotReservedErrorDescription
				equals: argm2_2 messageText.
			self assert: temp1 isOccupied.
			self deny: temp1 isReserved.
			self deny: temp1 isAvailable ].! !

!RoomTest methodsFor: 'testing'!
test09ProfitOfAvailableRoomIsCeroPesos
	| temp1 |
	temp1 := Room new.
	self
		assert: 0 * peso
		equals:
			(temp1
				profitUsing: self defaultPriceList
				ifAbsentGuestType: [ self fail ]).! !

!RoomTest methodsFor: 'testing'!
test10ProfitOfReservedRoomIsHalfTheMinPriceInList
	| temp1 |
	temp1 := Room new.
	temp1 reserve.
	self
		assert: self minPriceInList / 2
		equals:
			(temp1
				profitUsing: self defaultPriceList
				ifAbsentGuestType: [ self fail ]).! !

!RoomTest methodsFor: 'testing'!
test11ProfitOfOccupiedRoomDependsOnGuestType
	| temp1 temp2 |
	temp1 := Room new.
	temp1 receive: self guestTypeConference.
	temp2 := Room new.
	temp2 receive: self guestTypeVacation.
	self
		assert: (self defaultPriceList at: self guestTypeConference)
		equals:
			(temp1
				profitUsing: self defaultPriceList
				ifAbsentGuestType: [ self fail ]).
	self
		assert: (self defaultPriceList at: self guestTypeVacation)
		equals:
			(temp2
				profitUsing: self defaultPriceList
				ifAbsentGuestType: [ self fail ]).! !

!RoomTest methodsFor: 'testing'!
test12NoProfitOnOccupiedRoomByUnknownGuestType
	| temp1 |
	temp1 := Room new.
	temp1 receive: #unknownGuest.
	temp1
		profitUsing: self defaultPriceList
		ifAbsentGuestType: [ ^ self ].
	self failWith: 'should not calculate profit on room occupied by unknown guest type'.! !

!RoomTest methodsFor: 'testing'!
test13LossesOfAvailableRoomIsTheMaxPriceInList
	self shouldFail: [ | temp0_1 |
		temp0_1 := Room new.
		self
			assert: self maxPriceInList
			equals:
				(temp0_1
					lossUsing: self defaultPriceList
					ifAbsentGuestType: [ self fail ]) ].! !

!RoomTest methodsFor: 'testing'!
test14LossesOfReservedRoomIsCeroPesos
	self shouldFail: [ | temp0_1 |
		temp0_1 := Room new.
		temp0_1 reserve.
		self
			assert: 0 * peso
			equals:
				(temp0_1
					lossUsing: self defaultPriceList
					ifAbsentGuestType: [ self fail ]) ].! !

!RoomTest methodsFor: 'testing'!
test15LossesOfOccupiedRoomIsCeroPesos
	self shouldFail: [ | temp0_1 |
		temp0_1 := Room new.
		temp0_1 receive: self guestTypeVacation.
		self
			assert: 0 * peso
			equals:
				(temp0_1
					lossUsing: self defaultPriceList
					ifAbsentGuestType: [ self fail ]) ].! !

!RoomTest methodsFor: 'testing'!
test16CannotReserveWhenReserved
	| temp1 |
	temp1 := Room new.
	temp1 reserve.
	self
		should: [ temp1 reserve ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm2_2 |
			self
				assert: Room roomIsNotEmptyErrorDescription
				equals: argm2_2 messageText.
			self assert: temp1 isReserved ].! !

!RoomTest methodsFor: 'testing'!
test17CannotReserveWhenOccupied
	| temp1 |
	temp1 := Room new.
	temp1 receive: self guestTypeVacation.
	self
		should: [ temp1 reserve ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :argm2_2 |
			self
				assert: Room roomIsNotEmptyErrorDescription
				equals: argm2_2 messageText.
			self assert: temp1 isOccupied ].! !


!RoomTest methodsFor: 'create'!
defaultPriceList
	^ Dictionary new
		
			at: self guestTypeVacation
			put: self minPriceInList;
		
			at: self guestTypeConference
			put: self maxPriceInList;
		yourself.! !

!RoomTest methodsFor: 'create'!
guestTypeConference
	^ #conferenceGuest.! !

!RoomTest methodsFor: 'create'!
guestTypeVacation
	^ #vacationGuest.! !

!RoomTest methodsFor: 'create'!
maxPriceInList
	^ 200 * peso.! !

!RoomTest methodsFor: 'create'!
minPriceInList
	^ 100 * peso.! !


!classDefinition: #Floor category: #'ISW1-2024-1C-Parcial'!
Object subclass: #Floor
	instanceVariableNames: 'rooms prices'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2024-1C-Parcial'!

!Floor methodsFor: 'testing'!
isAvailable
	^ self totalRooms = self totalRoomsAvailable.! !


!Floor methodsFor: 'accessing'!
rooms
	^ rooms.! !


!Floor methodsFor: 'accounting'!
totalLosses
	| temp1 |
	temp1 := 0 * peso.
	rooms do: [ :argm1_3 |
		argm1_3 isAvailable ifTrue: [ temp1 := temp1 + prices values max ]].
	^ temp1.! !

!Floor methodsFor: 'accounting'!
totalProfits
	| temp1 |
	temp1 := 0 * peso.
	rooms do: [ :argm1_3 | | temp1_4 |
		argm1_3 isOccupied ifTrue: [
			temp1_4 := argm1_3
				profitUsing: prices
				ifAbsentGuestType: [ self class signalUnknownGuestType ].
			temp1 := temp1 + temp1_4 ]].
	^ temp1.! !


!Floor methodsFor: 'setters'!
setNumberOfRooms: arg1
	self class
		assertIsPositive: arg1
		ifFalse: [ self class signalNumberOfRoomsMustBePositive ].
	self class
		assertIsInteger: arg1
		ifFalse: [ self class signalNumberOfRoomsMustBeInteger ].
	self initializeRoomsWith: arg1.! !

!Floor methodsFor: 'setters'!
setPrices: arg1
	arg1 isEmpty ifTrue: [ self class signalNoPrices ].
	arg1 values do: [ :argm1_2 |
		self class
			assertIsPositive: argm1_2
			ifFalse: [ self class signalPriceMustBePositive ]].
	self initializeWith: arg1.! !


!Floor methodsFor: 'totals'!
totalRooms
	^ rooms size.! !

!Floor methodsFor: 'totals'!
totalRoomsAvailable
	^ rooms count: [ :argm0_1 |
		argm0_1 isAvailable ].! !

!Floor methodsFor: 'totals'!
totalRoomsOccupied
	^ rooms count: [ :argm0_1 |
		argm0_1 isOccupied ].! !

!Floor methodsFor: 'totals'!
totalRoomsReserved
	^ rooms count: [ :argm0_1 |
		argm0_1 isReserved ].! !


!Floor methodsFor: 'initialization'!
initializeNumberOfRooms: arg1 prices: arg2
	prices := arg2.
	self initializeRoomsWith: arg1.! !

!Floor methodsFor: 'initialization'!
initializeRoomsWith: arg1
	rooms := OrderedCollection new.
	arg1 timesRepeat: [ rooms add: Room new ].! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Floor class' category: #'ISW1-2024-1C-Parcial'!
Floor class
	instanceVariableNames: ''!

!Floor class methodsFor: 'assertions'!
assertIsInteger: arg1 ifFalse: arg2
	arg1 isInteger ifFalse: arg2.! !

!Floor class methodsFor: 'assertions'!
assertIsPositive: arg1 ifFalse: arg2
	arg1 strictlyPositive ifFalse: arg2.! !


!Floor class methodsFor: 'error messages'!
numberOfRoomsMustBeIntegerErrorDescription
	^ 'Number of rooms must be integer'.! !

!Floor class methodsFor: 'error messages'!
numberOfRoomsMustBePositiveErrorDescription
	^ 'The number of rooms must be positive'.! !

!Floor class methodsFor: 'error messages'!
priceMustBeIntegerErrorDescription
	^ 'Price must be integer'.! !

!Floor class methodsFor: 'error messages'!
priceMustBePositiveErrorDescription
	^ 'Price must be positive'.! !

!Floor class methodsFor: 'error messages'!
pricesListCannotBeEmptyErrorDescription
	^ 'Prices List must not be empty'.! !

!Floor class methodsFor: 'error messages'!
unknownGuestTypeErrorDescription
	^ 'The guest type is unknown'.! !


!Floor class methodsFor: 'exceptions'!
signalNoPrices
	self error: self pricesListCannotBeEmptyErrorDescription.! !

!Floor class methodsFor: 'exceptions'!
signalNumberOfRoomsMustBeInteger
	self error: self numberOfRoomsMustBeIntegerErrorDescription.! !

!Floor class methodsFor: 'exceptions'!
signalNumberOfRoomsMustBePositive
	self error: self numberOfRoomsMustBePositiveErrorDescription.! !

!Floor class methodsFor: 'exceptions'!
signalPriceMustBeInteger
	self error: self priceMustBeIntegerErrorDescription.! !

!Floor class methodsFor: 'exceptions'!
signalPriceMustBePositive
	self error: self priceMustBePositiveErrorDescription.! !

!Floor class methodsFor: 'exceptions'!
signalUnknownGuestType
	self error: self class unknownGuestTypeErrorDescription.! !


!Floor class methodsFor: 'instance creation'!
numberOfRooms: arg1 prices: arg2
	self
		assertIsPositive: arg1
		ifFalse: [ self signalNumberOfRoomsMustBePositive ].
	self
		assertIsInteger: arg1
		ifFalse: [ self signalNumberOfRoomsMustBeInteger ].
	arg2 isEmpty ifTrue: [ self signalNoPrices ].
	arg2 values do: [ :argm3_3 |
		self
			assertIsPositive: argm3_3
			ifFalse: [ self signalPriceMustBePositive ]].
	^ self new
		initializeNumberOfRooms: arg1
		prices: arg2.! !


!classDefinition: #Hotel category: #'ISW1-2024-1C-Parcial'!
Object subclass: #Hotel
	instanceVariableNames: 'floors availableRoomsCount fLoorsCollection'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2024-1C-Parcial'!

!Hotel methodsFor: 'accounting'!
totalLosses
	| temp1 |
	temp1 := 0.
	floors do: [ :argm1_3 |
		temp1 := temp1 + argm1_3 totalLosses ].
	^ temp1.! !

!Hotel methodsFor: 'accounting'!
totalProfits
	| temp1 |
	temp1 := 0.
	floors do: [ :argm1_3 |
		temp1 := temp1 + argm1_3 totalProfits ].
	^ temp1.! !


!Hotel methodsFor: 'initialization'!
initializeFloors: arg1
	floors := arg1.
	availableRoomsCount := self totalRooms.! !



!Hotel methodsFor: 'totals'!
totalRooms
	| temp2 temp3 |
	temp2 := 0.
	1
		to: floors size
		do: [ :temp1 |
			temp3 := floors at: temp1.
			1
				to: temp3 rooms size
				do: [ :temp4 |
					temp2 := temp2 + 1 ]].
	^ temp2.! !

!Hotel methodsFor: 'totals'!
totalRoomsAvailable
	^ availableRoomsCount.! !

!Hotel methodsFor: 'totals'!
totalRoomsOccupied
	| temp2 temp3 temp4 |
	temp2 := 0.
	1
		to: floors size
		do: [ :temp1 |
			temp4 := floors at: temp1.
			1
				to: temp4 rooms size
				do: [ :temp5 |
					temp3 := temp4 rooms at: temp5.
					temp3 isOccupied ifTrue: [ temp2 := temp2 + 1 ]]].
	^ temp2.! !

!Hotel methodsFor: 'totals'!
totalRoomsReserved
	| temp2 temp3 temp4 |
	temp2 := 0.
	1
		to: floors size
		do: [ :temp1 |
			temp4 := floors at: temp1.
			1
				to: temp4 rooms size
				do: [ :temp5 |
					temp3 := temp4 rooms at: temp5.
					temp3 isReserved ifTrue: [ temp2 := temp2 + 1 ]]].
	^ temp2.! !


!Hotel methodsFor: 'testing'!
isEmpty
	| temp2 temp3 temp4 |
	temp2 := true.
	1
		to: floors size
		do: [ :temp1 |
			temp4 := floors at: temp1.
			1
				to: temp4 rooms size
				do: [ :temp5 |
					temp3 := temp4 rooms at: temp5.
					temp2 := temp2 and: temp3 isAvailable ]].
	^ temp2.! !


!Hotel methodsFor: 'guests'!
receive: arg1 atFloor: arg2 atRoom: arg3
	| temp4 temp5 |
	temp4 := floors
		at: arg2
		ifAbsent: [ self class signalFloorNumberDoesNotExist ].
	temp5 := temp4 rooms
		at: arg3
		ifAbsent: [ self class signalRoomNumberDoesNotExist ].
	temp5 receive: arg1.
	availableRoomsCount := availableRoomsCount - 1.! !

!Hotel methodsFor: 'guests'!
receiveWithReservation: arg1 atFloor: arg2 atRoom: arg3
	| temp4 temp5 |
	temp4 := floors
		at: arg2
		ifAbsent: [ self class signalFloorNumberDoesNotExist ].
	temp5 := temp4 rooms
		at: arg3
		ifAbsent: [ self class signalRoomNumberDoesNotExist ].
	temp5 receiveWithReservation: arg1.! !

!Hotel methodsFor: 'guests'!
reserveRoom: arg1 atFloor: arg2
	| temp3 temp4 |
	temp3 := floors
		at: arg2
		ifAbsent: [ self class signalFloorNumberDoesNotExist ].
	temp4 := temp3 rooms
		at: arg1
		ifAbsent: [ self class signalRoomNumberDoesNotExist ].
	temp4 reserve.
	availableRoomsCount := availableRoomsCount - 1.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Hotel class' category: #'ISW1-2024-1C-Parcial'!
Hotel class
	instanceVariableNames: ''!

!Hotel class methodsFor: 'assertions'!
assertHaveFloors: arg1
	arg1 isEmpty ifTrue: [ self signalNoFloors ].! !


!Hotel class methodsFor: 'error description'!
floorNumberDoesNotExistErrorDescription
	^ 'Floor number does not exist'.! !

!Hotel class methodsFor: 'error description'!
noFloorsErrorDescription
	^ 'Cannot have a Hotel without floors'.! !

!Hotel class methodsFor: 'error description'!
roomNumberDoesNotExistErrorDescription
	^ 'Room number does not exist'.! !


!Hotel class methodsFor: 'exceptions'!
signalFloorNumberDoesNotExist
	self error: self floorNumberDoesNotExistErrorDescription.! !

!Hotel class methodsFor: 'exceptions'!
signalNoFloors
	self error: self noFloorsErrorDescription.! !

!Hotel class methodsFor: 'exceptions'!
signalRoomNumberDoesNotExist
	self error: self roomNumberDoesNotExistErrorDescription.! !


!Hotel class methodsFor: 'instance creation'!
floors: arg1
	self assertHaveFloors: arg1.
	^ self new initializeFloors: arg1.! !


!classDefinition: #Room category: #'ISW1-2024-1C-Parcial'!
Object subclass: #Room
	instanceVariableNames: 'guest'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2024-1C-Parcial'!

!Room methodsFor: 'guests'!
guestType
	^ guest.! !

!Room methodsFor: 'guests'!
receive: arg1
	(guest notNil or: [ guest = #reserved ])
		ifTrue: [ self error: self class roomIsNotEmptyErrorDescription ]
		ifFalse: [ guest := arg1 ].! !

!Room methodsFor: 'guests'!
receiveWithReservation: arg1
	guest = #reserved
		ifTrue: [ guest := arg1 ]
		ifFalse: [ self error: self class roomIsNotReservedErrorDescription ].! !

!Room methodsFor: 'guests'!
reserve
	(guest notNil or: [ guest = #reserved ])
		ifTrue: [ self error: self class roomIsNotEmptyErrorDescription ]
		ifFalse: [ guest := #reserved ].! !


!Room methodsFor: 'testing'!
isAvailable
	^ guest isNil.! !

!Room methodsFor: 'testing'!
isOccupied
	^ guest notNil or: [ guest = #reserved ].! !

!Room methodsFor: 'testing'!
isReserved
	^ guest = #reserved.! !


!Room methodsFor: 'accounting'!
profitUsing: arg1 ifAbsentGuestType: arg2
	guest isNil ifTrue: [ ^ 0 * peso ].
	guest = #reserved ifTrue: [ ^ arg1 values min / 2 ].
	(guest notNil or: [ guest = #reserved ]) ifTrue: [ ^ arg1
			at: guest
			ifAbsent: arg2 ].! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Room class' category: #'ISW1-2024-1C-Parcial'!
Room class
	instanceVariableNames: ''!

!Room class methodsFor: 'error messages'!
roomIsNotEmptyErrorDescription
	^ 'Room is not empty.'.! !

!Room class methodsFor: 'error messages'!
roomIsNotReservedErrorDescription
	^ 'Room is not reserved.'.! !
