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
;;;; package org.allbinary.animation

(defclass VectorRotationAnimation (VectorBaseRotationAnimation)
  ())

    
(defun VectorRotationAnimation.jnew_3 (l_currentPoints l_basicColor l_animationBehavior)
  (let ((this (make-instance 'VectorRotationAnimation)))
    (VectorRotationAnimation.jinit_3 this l_currentPoints l_basicColor l_animationBehavior)
    this))

(defun VectorRotationAnimation.jinit_3 (this l_currentPoints l_basicColor l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "VectorBaseRotationAnimation" 4 this (AngleInfo.jm_getInstance_1 (JR.i16 (JR.idiv (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (length l_currentPoints)))) l_currentPoints l_basicColor l_animationBehavior) nil)
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_getFrame_0 this))))
  this)

    
(unless (fboundp 'jm_setFrameByDirection_1) (cl-defgeneric jm_setFrameByDirection_1 (this p1)))
(cl-defmethod jm_setFrameByDirection_1 ((this VectorRotationAnimation) l_direction)
  (let (l_angle)
    (cl-block jreturn
        (setf l_angle (jm_getFrameAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (jm_adjustFrameToAngle_1 this l_angle))))

    
(unless (fboundp 'jm_setFrameToAngle_1) (cl-defgeneric jm_setFrameToAngle_1 (this p1)))
(cl-defmethod jm_setFrameToAngle_1 ((this VectorRotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_adjustFrameToAngle_1 this l_angle))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this VectorRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote VectorBaseRotationAnimation) (function jm_setFrame_1) this l_index)
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_getFrame_0 this)))))

    
(unless (fboundp 'jm_adjustFrame_1) (cl-defgeneric jm_adjustFrame_1 (this p1)))
(cl-defmethod jm_adjustFrame_1 ((this VectorRotationAnimation) l_newAngle)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this (jm_getFrameForAngle_2 (JR.lexicalField this 'f_frameUtil) l_newAngle (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo)))))))))

    
(unless (fboundp 'jm_adjustFrameToAngle_1) (cl-defgeneric jm_adjustFrameToAngle_1 (this p1)))
(cl-defmethod jm_adjustFrameToAngle_1 ((this VectorRotationAnimation) l_newAngle)
  (let ()
    (cl-block jreturn
        (jm_adjustFrame_1 this (jm_getValue_0 l_newAngle)))))
(JR.inheritStatics "VectorRotationAnimation" "VectorBaseRotationAnimation")


(JR.classPackage "VectorRotationAnimation" "org.allbinary.animation")

