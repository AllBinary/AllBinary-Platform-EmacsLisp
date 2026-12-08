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
;;;; package org.allbinary.game.ag.ai.scroller

(defclass PacePatrolAI (BasePatrolAI)
  ((f_trackingList :initform nil)
   (f_firingDistance :initform 0)
   (f_isFollowLimitedByTerrain :initform nil)))

(JR.registerInterfaces (quote PacePatrolAI) (quote (TrackingEventListenerInterface )))

    
(defun PacePatrolAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'PacePatrolAI)))
    (PacePatrolAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun PacePatrolAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasePatrolAI" 3 this l_hashtable l_ownerLayerInterface l_gameInput)
    
    
    (setf (slot-value this 'f_isFollowLimitedByTerrain) nil) nil)
        (jm_addListenerInterface_1 (TrackingEventHandler.jm_getInstance_0) this)
        (setf (JR.lexicalField this 'f_trackingList) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this PacePatrolAI) l_allBinaryLayerManager)
  (let (l_direction l_directionFactory)
    (cl-block jreturn
        (jm_update_0 this)
        (setf l_direction (jm_setFiringDirectionForTargetIfInRange_0 this))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (eq l_direction (slot-value l_directionFactory 'f_LEFT))
            (progn
            (if (or (not (eq (JR.lexicalField this 'f_lastKeyDirection) (JR.lexicalField this 'f_keyDirection))) (not (JR.lexicalField this 'f_isFollowLimitedByTerrain)))
                (progn
                (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (Canvas.jstatic_LEFT))))
            (setf (JR.lexicalField this 'f_keyDirection) (Canvas.jstatic_LEFT))
            (setf (JR.lexicalField this 'f_lastKeyDirection) (JR.lexicalField this 'f_keyDirection))
            (setf (JR.lexicalField this 'f_xTotalDistance) 0)
            (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1)))
            (if (eq l_direction (slot-value l_directionFactory 'f_RIGHT))
            (progn
            (if (or (not (eq (JR.lexicalField this 'f_lastKeyDirection) (JR.lexicalField this 'f_keyDirection))) (not (JR.lexicalField this 'f_isFollowLimitedByTerrain)))
                (progn
                (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (Canvas.jstatic_RIGHT))))
            (setf (JR.lexicalField this 'f_keyDirection) (Canvas.jstatic_RIGHT))
            (setf (JR.lexicalField this 'f_lastKeyDirection) (JR.lexicalField this 'f_keyDirection))
            (setf (JR.lexicalField this 'f_xTotalDistance) 0)
            (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1)))
            (progn
            (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (JR.lexicalField this 'f_keyDirection))))))))

    
(unless (fboundp 'jm_setFiringDirectionForTargetIfInRange_0) (cl-defgeneric jm_setFiringDirectionForTargetIfInRange_0 (this)))
(cl-defmethod jm_setFiringDirectionForTargetIfInRange_0 ((this PacePatrolAI))
  (let (l_directionFactory l_ownerLayerInterface l_direction l_lastTrackingEvent l_lastTrackingLayerInterface l_directionCompositeInterface l_size l_x l_y l_yDistance l_xDistance l_absXDistance l_absYDistance l_index)
    (cl-block jreturn
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_direction (slot-value l_directionFactory 'f_NOT_BORDERED_WITH))
        (setf l_lastTrackingEvent nil)
        (setf l_lastTrackingLayerInterface nil)
        (setf l_directionCompositeInterface nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_trackingList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_lastTrackingEvent (jm_get_1 (JR.lexicalField this 'f_trackingList) 0))
            (setf l_lastTrackingLayerInterface (jm_getLayerInterface_0 l_lastTrackingEvent))
            (setf l_x (jm_getXP_0 l_lastTrackingLayerInterface))
            (setf l_y (jm_getYP_0 l_lastTrackingLayerInterface))
            (setf l_yDistance (JR.i32 (- (JR.i32 (- (jm_getYP_0 l_ownerLayerInterface) l_y)) (jm_getHeight_0 l_ownerLayerInterface))))
            (setf l_xDistance (JR.i32 (- (JR.i32 (- (jm_getXP_0 l_ownerLayerInterface) l_x)) (jm_getWidth_0 l_ownerLayerInterface))))
            (setf l_absXDistance (abs l_xDistance))
            (setf l_absYDistance (abs l_yDistance))
            (if (<= l_absYDistance 100)
                (progn
                (if (< l_absXDistance (JR.idiv (jm_getFiringDistance_0 this) 2))
                    (progn
                    (setf l_directionCompositeInterface (jm_getOwnerLayerInterface_0 this))
                    (if (and (< l_xDistance 0) (eq (jm_getDirection_0 l_directionCompositeInterface) (slot-value l_directionFactory 'f_RIGHT)))
                        (progn
                        (setf l_direction (slot-value l_directionFactory 'f_RIGHT)))
                        (if (and (> l_xDistance 0) (eq (jm_getDirection_0 l_directionCompositeInterface) (slot-value l_directionFactory 'f_LEFT)))
                        (progn
                        (setf l_direction (slot-value l_directionFactory 'f_LEFT))))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_direction))))

    
(unless (fboundp 'jm_disable_0) (cl-defgeneric jm_disable_0 (this)))
(cl-defmethod jm_disable_0 ((this PacePatrolAI))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this PacePatrolAI) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onMovement_1) (cl-defgeneric jm_onMovement_1 (this p1)))
(cl-defmethod jm_onMovement_1 ((this PacePatrolAI) l_trackingEvent)
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_trackingList))
        (jm_add_1 (JR.lexicalField this 'f_trackingList) l_trackingEvent))))

    
(unless (fboundp 'jm_getFiringDistance_0) (cl-defgeneric jm_getFiringDistance_0 (this)))
(cl-defmethod jm_getFiringDistance_0 ((this PacePatrolAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_firingDistance)))))

    
(unless (fboundp 'jm_setFiringDistance_1) (cl-defgeneric jm_setFiringDistance_1 (this p1)))
(cl-defmethod jm_setFiringDistance_1 ((this PacePatrolAI) l_firingDistance)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_firingDistance) l_firingDistance))))
(JR.inheritStatics "PacePatrolAI" "BasePatrolAI")
(JR.inheritStatics "PacePatrolAI" "TrackingEventListenerInterface")


(JR.classPackage "PacePatrolAI" "org.allbinary.game.ag.ai.scroller")

