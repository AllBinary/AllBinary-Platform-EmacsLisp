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

(defclass BasePatrolAI (BasicAI)
  ((f_maxDistance :initform nil)
   (f_currentDistance :initform 0)
   (f_xTotalDistance :initform 0)
   (f_lastKeyDirection :initform 0)
   (f_keyDirection :initform 0)))

(defvar BasePatrolAI.jcell_MAX_DISTANCE :jnone)
(defun BasePatrolAI.jstatic_MAX_DISTANCE ()
  (when (eq BasePatrolAI.jcell_MAX_DISTANCE :jnone) (setq BasePatrolAI.jcell_MAX_DISTANCE nil) (setq BasePatrolAI.jcell_MAX_DISTANCE (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2)))
  BasePatrolAI.jcell_MAX_DISTANCE)
(defun BasePatrolAI.jset_MAX_DISTANCE (value) (setq BasePatrolAI.jcell_MAX_DISTANCE value))
(gv-define-simple-setter BasePatrolAI.jstatic_MAX_DISTANCE BasePatrolAI.jset_MAX_DISTANCE)

(defvar BasePatrolAI.jcell_DIRECTION_ARRAY :jnone)
(defun BasePatrolAI.jstatic_DIRECTION_ARRAY ()
  (when (eq BasePatrolAI.jcell_DIRECTION_ARRAY :jnone) (setq BasePatrolAI.jcell_DIRECTION_ARRAY nil) (setq BasePatrolAI.jcell_DIRECTION_ARRAY (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 3)))
  BasePatrolAI.jcell_DIRECTION_ARRAY)
(defun BasePatrolAI.jset_DIRECTION_ARRAY (value) (setq BasePatrolAI.jcell_DIRECTION_ARRAY value))
(gv-define-simple-setter BasePatrolAI.jstatic_DIRECTION_ARRAY BasePatrolAI.jset_DIRECTION_ARRAY)

(defvar BasePatrolAI.jcell_FIRING_DISTANCE :jnone)
(defun BasePatrolAI.jstatic_FIRING_DISTANCE ()
  (when (eq BasePatrolAI.jcell_FIRING_DISTANCE :jnone) (setq BasePatrolAI.jcell_FIRING_DISTANCE nil) (setq BasePatrolAI.jcell_FIRING_DISTANCE (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 4)))
  BasePatrolAI.jcell_FIRING_DISTANCE)
(defun BasePatrolAI.jset_FIRING_DISTANCE (value) (setq BasePatrolAI.jcell_FIRING_DISTANCE value))
(gv-define-simple-setter BasePatrolAI.jstatic_FIRING_DISTANCE BasePatrolAI.jset_FIRING_DISTANCE)

(defvar BasePatrolAI.jcell_SPEED :jnone)
(defun BasePatrolAI.jstatic_SPEED ()
  (when (eq BasePatrolAI.jcell_SPEED :jnone) (setq BasePatrolAI.jcell_SPEED nil) (setq BasePatrolAI.jcell_SPEED (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 5)))
  BasePatrolAI.jcell_SPEED)
(defun BasePatrolAI.jset_SPEED (value) (setq BasePatrolAI.jcell_SPEED value))
(gv-define-simple-setter BasePatrolAI.jstatic_SPEED BasePatrolAI.jset_SPEED)

    
(defun BasePatrolAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'BasePatrolAI)))
    (BasePatrolAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun BasePatrolAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    
    
    
    (setf (slot-value this 'f_lastKeyDirection) (Canvas.jstatic_RIGHT))
    (setf (slot-value this 'f_keyDirection) (Canvas.jstatic_RIGHT)) nil)
        (setf (JR.lexicalField this 'f_maxDistance) (jm_get_1 l_hashtable (BasePatrolAI.jstatic_MAX_DISTANCE)))
        (setf (JR.lexicalField this 'f_currentDistance) (jm_intValue_0 (JR.lexicalField this 'f_maxDistance)))))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this BasePatrolAI))
  (let ()
    (cl-block jreturn
        (jm_updateTotalDistance_0 this)
        (jm_changeDirectionIfReachedPacingAreaMax_0 this))))

    
(unless (fboundp 'jm_updateTotalDistance_0) (cl-defgeneric jm_updateTotalDistance_0 (this)))
(cl-defmethod jm_updateTotalDistance_0 ((this BasePatrolAI))
  (let (l_velocityInterfaceCompositeInterface l_velocityProperties)
    (cl-block jreturn
        (setf l_velocityInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_velocityProperties (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))
        (setf (JR.lexicalField this 'f_xTotalDistance) (JR.i32 (+ (JR.lexicalField this 'f_xTotalDistance) (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties))))))))

    
(unless (fboundp 'jm_changeDirectionIfReachedPacingAreaMax_0) (cl-defgeneric jm_changeDirectionIfReachedPacingAreaMax_0 (this)))
(cl-defmethod jm_changeDirectionIfReachedPacingAreaMax_0 ((this BasePatrolAI))
  (let (l_mathUtil l_totalDistance)
    (cl-block jreturn
        (setf l_mathUtil (MathUtil.jm_getInstance_0))
        (setf l_totalDistance (jm_abs_1 l_mathUtil (JR.lexicalField this 'f_xTotalDistance)))
        (if (> l_totalDistance (JR.lexicalField this 'f_currentDistance))
            (progn
            (jm_nextDirection_0 this))))))

    
(unless (fboundp 'jm_nextDirection_0) (cl-defgeneric jm_nextDirection_0 (this)))
(cl-defmethod jm_nextDirection_0 ((this BasePatrolAI))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_lastKeyDirection) (Canvas.jstatic_LEFT))
            (progn
            (setf (JR.lexicalField this 'f_keyDirection) (Canvas.jstatic_RIGHT))
            (setf (JR.lexicalField this 'f_lastKeyDirection) (JR.lexicalField this 'f_keyDirection))
            (setf (JR.lexicalField this 'f_xTotalDistance) 0))
            (if (= (JR.lexicalField this 'f_lastKeyDirection) (Canvas.jstatic_RIGHT))
            (progn
            (setf (JR.lexicalField this 'f_keyDirection) (Canvas.jstatic_LEFT))
            (setf (JR.lexicalField this 'f_lastKeyDirection) (JR.lexicalField this 'f_keyDirection))
            (setf (JR.lexicalField this 'f_xTotalDistance) 0)))))))

    
(unless (fboundp 'jm_disable_0) (cl-defgeneric jm_disable_0 (this)))
(cl-defmethod jm_disable_0 ((this BasePatrolAI))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "BasePatrolAI" "BasicAI")


(JR.classPackage "BasePatrolAI" "org.allbinary.game.ag.ai.scroller")

