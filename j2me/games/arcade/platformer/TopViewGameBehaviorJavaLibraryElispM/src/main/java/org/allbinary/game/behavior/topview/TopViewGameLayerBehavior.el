;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview

(defclass TopViewGameLayerBehavior (GameLayerBehavior)
  ((f_maxGravityActionIndex :initform 0)
   (f_isJumpAction :initform nil)
   (f_isJumpOver :initform nil)
   (f_isFallingWithoutJumpAttempt :initform nil)
   (f_gravityActionIndex :initform 0)))

    
(defun TopViewGameLayerBehavior.jnew_1 (l_maxGravityActionIndex)
  (let ((this (make-instance 'TopViewGameLayerBehavior)))
    (TopViewGameLayerBehavior.jinit_1 this l_maxGravityActionIndex)
    this))

(defun TopViewGameLayerBehavior.jinit_1 (this l_maxGravityActionIndex)
  (JR.superInit "GameLayerBehavior" 0 this)
    
    (setf (slot-value this 'f_isJumpAction) t)
    (setf (slot-value this 'f_isJumpOver) nil)
    (setf (slot-value this 'f_isFallingWithoutJumpAttempt) nil)
    (setf (slot-value this 'f_gravityActionIndex) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxGravityActionIndex) l_maxGravityActionIndex)))
  this)

    
(unless (fboundp 'jm_gravity_0) (cl-defgeneric jm_gravity_0 (this)))
(cl-defmethod jm_gravity_0 ((this TopViewGameLayerBehavior))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_gravityActionIndex) 0)
            (progn
            (setf (JR.lexicalField this 'f_gravityActionIndex) (JR.i32 (+ (JR.lexicalField this 'f_gravityActionIndex) 1)))
            (setf (JR.lexicalField this 'f_isFallingWithoutJumpAttempt) t))))))

    
(unless (fboundp 'jm_land_1) (cl-defgeneric jm_land_1 (this p1)))
(cl-defmethod jm_land_1 ((this TopViewGameLayerBehavior) l_velocityProperties)
  (let ()
    (cl-block jreturn
        (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties) 0)
        (jm_landReset_0 this))))

    
(unless (fboundp 'jm_landReset_0) (cl-defgeneric jm_landReset_0 (this)))
(cl-defmethod jm_landReset_0 ((this TopViewGameLayerBehavior))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gravityActionIndex) 0)
        (setf (JR.lexicalField this 'f_isFallingWithoutJumpAttempt) nil)
        (setf (JR.lexicalField this 'f_isJumpAction) t)
        (setf (JR.lexicalField this 'f_isJumpOver) nil))))

    
(unless (fboundp 'jm_up_4) (cl-defgeneric jm_up_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_up_4 ((this TopViewGameLayerBehavior) l_velocityProperties l_acceleration l_jumpBehavior l_accelerationMultiplier)
  (let (l_acceleration2)
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_isJumpOver))
            (progn
            (if (< (JR.lexicalField this 'f_gravityActionIndex) (JR.lexicalField this 'f_maxGravityActionIndex))
                (progn
                (setf l_acceleration2 (JR.i32 (* (JR.i32 (- (jm_getForward_0 l_acceleration))) l_accelerationMultiplier)))
                (jm_addint_1 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties) l_acceleration2)
                (jm_limitXYToForwardAndReverseMaxVelocity_0 l_velocityProperties)
                (setf (JR.lexicalField this 'f_gravityActionIndex) (JR.i32 (+ (JR.lexicalField this 'f_gravityActionIndex) 1))))
                (progn
                nil)))
            (progn
            nil))
        (if (JR.lexicalField this 'f_isJumpAction)
            (progn
            (jm_process_0 l_jumpBehavior)
            (setf (JR.lexicalField this 'f_isJumpAction) nil))))))

    
(unless (fboundp 'jm_inputFrames_1) (cl-defgeneric jm_inputFrames_1 (this p1)))
(cl-defmethod jm_inputFrames_1 ((this TopViewGameLayerBehavior) l_velocityProperties)
  (let ()
    (cl-block jreturn
        (if (and (> (JR.lexicalField this 'f_gravityActionIndex) 0) (> (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties)) 0))
            (progn
            (setf (JR.lexicalField this 'f_isJumpOver) t))))))
(JR.inheritStatics "TopViewGameLayerBehavior" "GameLayerBehavior")


(JR.classPackage "TopViewGameLayerBehavior" "org.allbinary.game.behavior.topview")

