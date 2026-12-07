package com.gametest.springprojekt.exception;

import com.gametest.springprojekt.dto.ErrorDto;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(BackpackIsAlreadyFullException.class)
    public ResponseEntity<ErrorDto> handleBackpackIsAlreadyFull(BackpackIsAlreadyFullException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "BACKPACK_ALREADY_FULL",
                        "Your backpack is already full!"
                ));
    }

    @ExceptionHandler(BackpackItemNotFoundException.class)
    public ResponseEntity<ErrorDto> handleBackpackItemNotFound(BackpackItemNotFoundException e) {
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ErrorDto(
                        "BACKPACK_ITEM_NOT_FOUND",
                        "Internal server error!"
                ));
    }

    @ExceptionHandler(CharacterNotFoundException.class)
    public ResponseEntity<ErrorDto> handleCharacterNotFound(CharacterNotFoundException e) {
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ErrorDto(
                        "CHARACTER_NOT_FOUND",
                        "Internal server error!"
                ));
    }

    @ExceptionHandler(EquipmentItemNotFoundException.class)
    public ResponseEntity<ErrorDto> handleEquipmentItemNotFound(EquipmentItemNotFoundException e) {
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ErrorDto(
                        "EQUIPMENT_ITEM_NOT_FOUND",
                        "Internal server error"
                ));
    }

    @ExceptionHandler(InsufficientMoneyException.class)
    public ResponseEntity<ErrorDto> handleInsufficientMoney(InsufficientMoneyException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "INSUFFICIENT_MONEY",
                        "Not enough money!"
                ));
    }

    @ExceptionHandler(InsufficientVotesException.class)
    public ResponseEntity<ErrorDto> handleInsufficientVotes(InsufficientVotesException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "INSUFFICIENT_VOTES",
                        "Not enough votes cast!"
                ));
    }

    @ExceptionHandler(VotingAlreadyActiveException.class)
    public ResponseEntity<ErrorDto> handleVotingAlreadyAcitve(VotingAlreadyActiveException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "VOTING_ALREADY_ACTIVE",
                        "A vote is already in progress"
                ));
    }

    @ExceptionHandler(InvalidInputValueException.class)
    public ResponseEntity<ErrorDto> handleInvalidInputValue(InvalidInputValueException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "INVALID_INPUT_VALUE",
                        "Invalid value: " + e.getMessage()
                ));
    }

    @ExceptionHandler(InvalidItemTypeException.class)
    public ResponseEntity<ErrorDto> handleInvalidItemType(InvalidItemTypeException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "INVALID_ITEM_TYPE",
                        "Invalid item type!"
                ));
    }

    @ExceptionHandler(InvalidSlotException.class)
    public ResponseEntity<ErrorDto> handleInvalidSlotException(InvalidSlotException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "INVALID_SLOT",
                        "Invalid item slot!"
                ));
    }

    @ExceptionHandler(ItemNotFoundException.class)
    public ResponseEntity<ErrorDto> handleItemNotFound(ItemNotFoundException e) {
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ErrorDto(
                        "ITEM_NOT_FOUND",
                        "Internal server error!"
                ));
    }

    @ExceptionHandler(NoActiveQuestException.class)
    public ResponseEntity<ErrorDto> handleNoActiveQuest(NoActiveQuestException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "NO_ACTIVE_QUEST",
                        "You have no active quest!"
                ));
    }

    @ExceptionHandler(NotEnoughAvailableBaseItemsException.class)
    public ResponseEntity<ErrorDto> handleNotEnoughAvailableBaseItems(NotEnoughAvailableBaseItemsException e) {
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ErrorDto(
                        "NOT_ENOUGH_AVAILABLE_BASE_ITEMS",
                        "Internal server error!"
                ));
    }

    @ExceptionHandler(QuestStillActiveException.class)
    public ResponseEntity<ErrorDto> handleQuestStillActive(QuestStillActiveException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "QUEST_STILL_ACTIVE",
                        "Your quest is still active!"
                ));
    }

    @ExceptionHandler(SlotAlreadyOccupiedException.class)
    public ResponseEntity<ErrorDto> handleSlotAlreadyOccupied(SlotAlreadyOccupiedException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "SLOT_ALREADY_OCCUPIED",
                        "This spot is already occupied!"
                ));
    }

    @ExceptionHandler(QuestNotFoundException.class)
    public ResponseEntity<ErrorDto> handleQuestNotFound(QuestNotFoundException e) {
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ErrorDto(
                        "QUEST_NOT_FOUND",
                        "Internal server error!"
                ));
    }

    @ExceptionHandler(PaymentUnsuccessfulException.class)
    public ResponseEntity<ErrorDto> handlePaymentUnsuccessful(PaymentUnsuccessfulException e) {
        return ResponseEntity
                .status(HttpStatus.PAYMENT_REQUIRED)
                .body(new ErrorDto(
                        "PAYMENT_FAILED",
                        "Failed to process payment"
                ));
    }


    @ExceptionHandler(VehicleIsAlreadyRentedException.class)
    public ResponseEntity<ErrorDto> handleVehicleIsAlreadyRented(VehicleIsAlreadyRentedException e) {
        return ResponseEntity
                .status(HttpStatus.METHOD_NOT_ALLOWED)
                .body(new ErrorDto(
                        "VEHICLE_IS_ALREADY_RENTED",
                        "You already have an active vehicle! Cancel your current vehicle in the character panel first."
                ));
    }

    @ExceptionHandler(UserIsBannedException.class)
    public ResponseEntity<ErrorDto> handleUserIsBanned(UserIsBannedException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "USER_IS_BANNED",
                        "Your account is banned!"
                ));
    }

    @ExceptionHandler(TooManyEffectsException.class)
    public ResponseEntity<ErrorDto> handleTooManyEffects(TooManyEffectsException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "TOO_MANY_EFFECTS",
                        "You already have the maximum number of effects!"
                ));
    }

    @ExceptionHandler(EffectAlreadyActiveException.class)
    public ResponseEntity<ErrorDto> handleEffectAlreadyActive(EffectAlreadyActiveException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "EFFECT_ALREADY_ACTIVE",
                        "This effect is already active!"
                ));
    }

    @ExceptionHandler(CharacterIsInAGangException.class)
    public ResponseEntity<ErrorDto> handleCharacterAlreadyInGang(CharacterIsInAGangException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "CHARACTER_ALREADY_IN_GANG",
                        "You are already a guild member!"
                ));
    }

    @ExceptionHandler(GangNameTakenException.class)
    public ResponseEntity<ErrorDto> GangNameTaken(GangNameTakenException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "GANG_NAME_TAKEN",
                        "A guild with this name already exists!"
                ));
    }

    @ExceptionHandler(PermissionDeniedException.class)
    public ResponseEntity<ErrorDto> PermissionDenied(PermissionDeniedException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "PERMISSION_DENIED",
                        "You have no permission to perform this operation!"
                ));
    }

    @ExceptionHandler(CannotAttackSelfException.class)
    public ResponseEntity<ErrorDto> CannotAttackSelf(CannotAttackSelfException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "CANNOT_SELF_ATTACK",
                        "You cannot attack yourself!"
                ));
    }

    @ExceptionHandler(GangAlreadyFullException.class)
    public ResponseEntity<ErrorDto> GangAlreadyFull(GangAlreadyFullException e) {
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ErrorDto(
                        "GANG_ALREADY_FULL",
                        "This guild is already full."
                ));
    }
}
