;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.ag.ai

(defclass DiveAndDirectionalTrackingAI (BasicAI)
  ((f_mathUtil :initform nil)
   (f_directionFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_list :initform nil)
   (f_directionalInterface :initform nil)
   (f_velocityInterface :initform nil)
   (f_directionToKeyMap :initform nil)
   (f_initialDropped :initform nil)
   (f_diveP :initform nil)
   (f_directionOfTarget :initform nil)
   (f_MIN_DISTANCE :initform 0)
   (f_lastTrackingLayerInterface :initform nil)
   (f_artificialIntelligenceInterface :initform nil)
   (f_aiVistor :initform nil)
   (f_lastDirection :initform nil)))

(JR.registerInterfaces (quote DiveAndDirectionalTrackingAI) (quote (TrackingEventListenerInterface DestroyedEventListenerInterface )))

    
(defun DiveAndDirectionalTrackingAI.jnew_4 (l_ownerLayerInterface l_artificialIntelligenceInterface l_gameInput l_visitor)
  (let ((this (make-instance 'DiveAndDirectionalTrackingAI)))
    (DiveAndDirectionalTrackingAI.jinit_4 this l_ownerLayerInterface l_artificialIntelligenceInterface l_gameInput l_visitor)
    this))

(defun DiveAndDirectionalTrackingAI.jinit_4 (this l_ownerLayerInterface l_artificialIntelligenceInterface l_gameInput l_visitor)
  (let (l_directionalCompositeInterface l_velocityInterfaceCompositeInterface)
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_directionFactory) (DirectionFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 500))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    
    
    (setf (slot-value this 'f_directionToKeyMap) (vector (Canvas.jstatic_LEFT) (Canvas.jstatic_DOWN) (Canvas.jstatic_UP) (Canvas.jstatic_RIGHT)))
    
    
    (setf (slot-value this 'f_directionOfTarget) (Direction.jm_getInstance_1 0))
    (setf (slot-value this 'f_MIN_DISTANCE) 40)
    (setf (slot-value this 'f_lastTrackingLayerInterface) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    
    
    (setf (slot-value this 'f_lastDirection) (slot-value (DirectionFactory.jm_getInstance_0) 'f_NO_DIRECTION)) nil)
        (setf (JR.lexicalField this 'f_aiVistor) l_visitor)
        (setf (JR.lexicalField this 'f_artificialIntelligenceInterface) l_artificialIntelligenceInterface)
        (setf l_directionalCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf (JR.lexicalField this 'f_directionalInterface) (jm_getDirectionalInterface_0 l_directionalCompositeInterface))
        (setf l_velocityInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf (JR.lexicalField this 'f_velocityInterface) (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))
        (jm_addListenerInterface_1 (DestroyedEventHandler.jm_getInstance_0) this)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this DiveAndDirectionalTrackingAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isBeyondTarget_0 this)
            (progn
            (jm_init_0 this)
            (jm_zero_0 (JR.lexicalField this 'f_velocityInterface))))
        (if (not (JR.lexicalField this 'f_diveP))
            (progn
            (jm_target_1 this l_allBinaryLayerManager))
            (progn
            (jm_dive_0 this)
            (jm_attack_0 this)))
        (jm_clear_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_diveP) nil)
        (setf (JR.lexicalField this 'f_directionOfTarget) (slot-value (DirectionFactory.jm_getInstance_0) 'f_NOT_BORDERED_WITH))
        (jm_addListenerInterface_1 (TrackingEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_target_1) (cl-defgeneric jm_target_1 (this p1)))
(cl-defmethod jm_target_1 ((this DiveAndDirectionalTrackingAI) l_allBinaryLayerManager)
  (let (l_lastTrackingEvent l_layerInterface l_ownerLayerInterface l_groupArray l_ownerGroupArray l_x l_y l_yDistance l_xDistance l_directionFactory)
    (cl-block jreturn
        (if (= (jm_size_0 (JR.lexicalField this 'f_list)) 0)
            (progn
            (cl-return-from jreturn)))
        (setf l_lastTrackingEvent (jm_removeAt_1 (JR.lexicalField this 'f_list) 0))
        (setf (JR.lexicalField this 'f_lastTrackingLayerInterface) (jm_getLayerInterface_0 l_lastTrackingEvent))
        (setf l_layerInterface (JR.lexicalField this 'f_lastTrackingLayerInterface))
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_groupArray (jm_getGroupInterface_0 l_layerInterface))
        (setf l_ownerGroupArray (jm_getGroupInterface_0 l_ownerLayerInterface))
        (if (eq l_groupArray l_ownerGroupArray)
            (progn
            (cl-return-from jreturn)))
        (setf l_x (jm_getXP_0 (JR.lexicalField this 'f_lastTrackingLayerInterface)))
        (setf l_y (jm_getYP_0 (JR.lexicalField this 'f_lastTrackingLayerInterface)))
        (setf l_yDistance (JR.i32 (- (JR.i32 (- (jm_getYP_0 l_ownerLayerInterface) l_y)) (jm_getHeight_0 l_ownerLayerInterface))))
        (setf l_xDistance (JR.i32 (- (JR.i32 (- (jm_getXP_0 l_ownerLayerInterface) l_x)) (jm_getWidth_0 l_ownerLayerInterface))))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (> (jm_abs_1 (JR.lexicalField this 'f_mathUtil) l_yDistance) (jm_abs_1 (JR.lexicalField this 'f_mathUtil) l_xDistance))
            (progn
            (if (> l_yDistance (JR.lexicalField this 'f_MIN_DISTANCE))
                (progn
                (setf (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_UP)))
                (if (< l_yDistance (JR.i32 (- (JR.lexicalField this 'f_MIN_DISTANCE))))
                (progn
                (setf (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_DOWN))))))
            (progn
            (if (> l_xDistance (JR.lexicalField this 'f_MIN_DISTANCE))
                (progn
                (setf (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_LEFT)))
                (if (< l_xDistance (JR.i32 (- (JR.lexicalField this 'f_MIN_DISTANCE))))
                (progn
                (setf (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_RIGHT)))))))
        (if (and (not (JR.lexicalField this 'f_initialDropped)) (not (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_NOT_BORDERED_WITH))))
            (progn
            (jm_drop_0 this)))
        (if (JR.lexicalField this 'f_initialDropped)
            (progn
            (if (or (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_UP)) (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_DOWN)))
                (progn
                (jm_verticalTargeting_1 this l_x))
                (if (or (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_LEFT)) (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value l_directionFactory 'f_RIGHT)))
                (progn
                (jm_horizontalTargeting_1 this l_y))
                (progn
                (jm_processAI_1 (JR.lexicalField this 'f_artificialIntelligenceInterface) l_allBinaryLayerManager)))))))))

    
(unless (fboundp 'jm_verticalTargeting_1) (cl-defgeneric jm_verticalTargeting_1 (this p1)))
(cl-defmethod jm_verticalTargeting_1 ((this DiveAndDirectionalTrackingAI) l_x)
  (let (l_ownerLayerInterface)
    (cl-block jreturn
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (if (< (jm_getXP_0 l_ownerLayerInterface) l_x)
            (progn
            (jm_moveRight_0 this)))
        (if (> (jm_getXP_0 l_ownerLayerInterface) l_x)
            (progn
            (jm_moveLeft_0 this)))
        (if (and (> (jm_getXP_0 l_ownerLayerInterface) (JR.i32 (- l_x 3))) (< (jm_getXP_0 l_ownerLayerInterface) (JR.i32 (+ l_x 3))))
            (progn
            (jm_setDive_0 this))))))

    
(unless (fboundp 'jm_horizontalTargeting_1) (cl-defgeneric jm_horizontalTargeting_1 (this p1)))
(cl-defmethod jm_horizontalTargeting_1 ((this DiveAndDirectionalTrackingAI) l_y)
  (let (l_ownerLayerInterface)
    (cl-block jreturn
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (if (< (jm_getYP_0 l_ownerLayerInterface) l_y)
            (progn
            (jm_moveDown_0 this)))
        (if (> (jm_getYP_0 l_ownerLayerInterface) l_y)
            (progn
            (jm_moveUp_0 this)))
        (if (and (> (jm_getYP_0 l_ownerLayerInterface) (JR.i32 (- l_y 3))) (< (jm_getYP_0 l_ownerLayerInterface) (JR.i32 (+ l_y 3))))
            (progn
            (jm_setDive_0 this))))))

    
(unless (fboundp 'jm_setDive_0) (cl-defgeneric jm_setDive_0 (this)))
(cl-defmethod jm_setDive_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_diveP) t)
        (jm_zero_0 (JR.lexicalField this 'f_velocityInterface))
        (jm_removeListener_1 (TrackingEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_moveRight_0) (cl-defgeneric jm_moveRight_0 (this)))
(cl-defmethod jm_moveRight_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (jm_setLastDirection_1 this (slot-value (JR.lexicalField this 'f_directionFactory) 'f_RIGHT))
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_directionalInterface) (JR.lexicalField this 'f_lastDirection))
        (jm_visit_1 (JR.lexicalField this 'f_aiVistor) this))))

    
(unless (fboundp 'jm_moveLeft_0) (cl-defgeneric jm_moveLeft_0 (this)))
(cl-defmethod jm_moveLeft_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (jm_setLastDirection_1 this (slot-value (JR.lexicalField this 'f_directionFactory) 'f_LEFT))
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_directionalInterface) (JR.lexicalField this 'f_lastDirection))
        (jm_visit_1 (JR.lexicalField this 'f_aiVistor) this))))

    
(unless (fboundp 'jm_moveDown_0) (cl-defgeneric jm_moveDown_0 (this)))
(cl-defmethod jm_moveDown_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (jm_setLastDirection_1 this (slot-value (JR.lexicalField this 'f_directionFactory) 'f_DOWN))
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_directionalInterface) (JR.lexicalField this 'f_lastDirection))
        (jm_visit_1 (JR.lexicalField this 'f_aiVistor) this))))

    
(unless (fboundp 'jm_moveUp_0) (cl-defgeneric jm_moveUp_0 (this)))
(cl-defmethod jm_moveUp_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (jm_setLastDirection_1 this (slot-value (JR.lexicalField this 'f_directionFactory) 'f_UP))
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_directionalInterface) (JR.lexicalField this 'f_lastDirection))
        (jm_visit_1 (JR.lexicalField this 'f_aiVistor) this))))

    
(unless (fboundp 'jm_dive_0) (cl-defgeneric jm_dive_0 (this)))
(cl-defmethod jm_dive_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_directionalInterface) (JR.lexicalField this 'f_directionOfTarget))
        (jm_visit_1 (JR.lexicalField this 'f_aiVistor) this))))

    
(unless (fboundp 'jm_attack_0) (cl-defgeneric jm_attack_0 (this)))
(cl-defmethod jm_attack_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1)))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (setf (JR.lexicalField this 'f_initialDropped) t)
            (jm_visit_1 (JR.lexicalField this 'f_aiVistor) this))))))

    
(unless (fboundp 'jm_isBeyondTarget_0) (cl-defgeneric jm_isBeyondTarget_0 (this)))
(cl-defmethod jm_isBeyondTarget_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value (JR.lexicalField this 'f_directionFactory) 'f_DOWN))
            (progn
            (if (> (jm_getYP_0 (jm_getOwnerLayerInterface_0 this)) (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_lastTrackingLayerInterface)) (JR.lexicalField this 'f_MIN_DISTANCE))))
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))
            (if (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value (JR.lexicalField this 'f_directionFactory) 'f_UP))
            (progn
            (if (< (jm_getYP_0 (jm_getOwnerLayerInterface_0 this)) (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_lastTrackingLayerInterface)) (JR.lexicalField this 'f_MIN_DISTANCE))))
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))
            (if (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value (JR.lexicalField this 'f_directionFactory) 'f_RIGHT))
            (progn
            (if (> (jm_getXP_0 (jm_getOwnerLayerInterface_0 this)) (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_lastTrackingLayerInterface)) (JR.lexicalField this 'f_MIN_DISTANCE))))
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))
            (if (eq (JR.lexicalField this 'f_directionOfTarget) (slot-value (JR.lexicalField this 'f_directionFactory) 'f_LEFT))
            (progn
            (if (< (jm_getXP_0 (jm_getOwnerLayerInterface_0 this)) (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_lastTrackingLayerInterface)) (JR.lexicalField this 'f_MIN_DISTANCE))))
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))
            (progn
            (cl-return-from jreturn nil)))))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this DiveAndDirectionalTrackingAI) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onMovement_1) (cl-defgeneric jm_onMovement_1 (this p1)))
(cl-defmethod jm_onMovement_1 ((this DiveAndDirectionalTrackingAI) l_trackingEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_trackingEvent))))

    
(unless (fboundp 'jm_onDestroyed_1) (cl-defgeneric jm_onDestroyed_1 (this p1)))
(cl-defmethod jm_onDestroyed_1 ((this DiveAndDirectionalTrackingAI) l_destroyedEvent)
  (let ()
    (cl-block jreturn
        (if (eq (jm_getOwnerLayerInterface_0 this) (jm_getLayerInterface_0 l_destroyedEvent))
            (progn
            (jm_removeListener_1 (TrackingEventHandler.jm_getInstance_0) this)
            (jm_removeListener_1 (DestroyedEventHandler.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_setLastDirection_1) (cl-defgeneric jm_setLastDirection_1 (this p1)))
(cl-defmethod jm_setLastDirection_1 ((this DiveAndDirectionalTrackingAI) l_lastDirection)
  (let (l_value)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastDirection) l_lastDirection)
        (setf l_value (jm_getValue_0 (jm_getLastDirection_0 this)))
        (if (< l_value 4)
            (progn
            (JR.superCall (quote BasicAI) (function jm_setLastKey_1) this (aref (JR.lexicalField this 'f_directionToKeyMap) l_value)))))))

    
(unless (fboundp 'jm_setLastKey_1) (cl-defgeneric jm_setLastKey_1 (this p1)))
(cl-defmethod jm_setLastKey_1 ((this DiveAndDirectionalTrackingAI) l_lastKey)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicAI) (function jm_setLastKey_1) this l_lastKey)
        (if (= (jm_getLastKey_0 this) (Canvas.jstatic_LEFT))
            (progn
            (setf (JR.lexicalField this 'f_lastDirection) (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT)))
            (if (= (jm_getLastKey_0 this) (Canvas.jstatic_DOWN))
            (progn
            (setf (JR.lexicalField this 'f_lastDirection) (slot-value (DirectionFactory.jm_getInstance_0) 'f_DOWN)))
            (if (= (jm_getLastKey_0 this) (Canvas.jstatic_UP))
            (progn
            (setf (JR.lexicalField this 'f_lastDirection) (slot-value (DirectionFactory.jm_getInstance_0) 'f_UP)))
            (if (= (jm_getLastKey_0 this) (Canvas.jstatic_RIGHT))
            (progn
            (setf (JR.lexicalField this 'f_lastDirection) (slot-value (DirectionFactory.jm_getInstance_0) 'f_RIGHT))))))))))

    
(unless (fboundp 'jm_getLastDirection_0) (cl-defgeneric jm_getLastDirection_0 (this)))
(cl-defmethod jm_getLastDirection_0 ((this DiveAndDirectionalTrackingAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastDirection)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this DiveAndDirectionalTrackingAI))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote BasicAI) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer " LastDirection: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getLastDirection_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "DiveAndDirectionalTrackingAI" "BasicAI")
(JR.inheritStatics "DiveAndDirectionalTrackingAI" "TrackingEventListenerInterface")
(JR.inheritStatics "DiveAndDirectionalTrackingAI" "DestroyedEventListenerInterface")


(JR.classPackage "DiveAndDirectionalTrackingAI" "org.allbinary.game.ag.ai")

