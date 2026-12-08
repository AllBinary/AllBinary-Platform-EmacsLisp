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

(defclass RotationAnimation (IndexedAnimation)
  ((f_frameUtil :initform nil)
   (f_directionUtil :initform nil)
   (f_angleInfo :initform nil)
   (f_circularIndexUtil :initform nil)))

(JR.registerInterfaces (quote RotationAnimation) (quote (RotationAnimationInterface )))

    
(defun RotationAnimation.jnew_3 (l_angleInfo l_circularIndexUtil l_animationBehavior)
  (let ((this (make-instance 'RotationAnimation)))
    (RotationAnimation.jinit_3 this l_angleInfo l_circularIndexUtil l_animationBehavior)
    this))

(defun RotationAnimation.jinit_3 (this l_angleInfo l_circularIndexUtil l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
    (setf (slot-value this 'f_directionUtil) (DirectionUtil.jm_getInstance_0))
    
     nil)
        (setf (JR.lexicalField this 'f_angleInfo) l_angleInfo)
        (setf (JR.lexicalField this 'f_circularIndexUtil) l_circularIndexUtil)))
  this)

    
(unless (fboundp 'jm_nextRotationX_0) (cl-defgeneric jm_nextRotationX_0 (this)))
(cl-defmethod jm_nextRotationX_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_previousRotationX_0) (cl-defgeneric jm_previousRotationX_0 (this)))
(cl-defmethod jm_previousRotationX_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) (jm_previous_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_nextRotationZ_0) (cl-defgeneric jm_nextRotationZ_0 (this)))
(cl-defmethod jm_nextRotationZ_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_previousRotationZ_0) (cl-defgeneric jm_previousRotationZ_0 (this)))
(cl-defmethod jm_previousRotationZ_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this RotationAnimation) l_index)
  (let (l_newFrame)
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) l_index)
        (setf l_newFrame (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) l_newFrame))))

    
(unless (fboundp 'jm_setFrameByDirection_1) (cl-defgeneric jm_setFrameByDirection_1 (this p1)))
(cl-defmethod jm_setFrameByDirection_1 ((this RotationAnimation) l_direction)
  (let (l_angle)
    (cl-block jreturn
        (setf l_angle (jm_getFrameAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (jm_adjustFrameToAngle_1 this l_angle))))

    
(unless (fboundp 'jm_setFrameToAngle_1) (cl-defgeneric jm_setFrameToAngle_1 (this p1)))
(cl-defmethod jm_setFrameToAngle_1 ((this RotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_adjustFrameToAngle_1 this l_angle))))

    
(unless (fboundp 'jm_adjustFrameToAngle_1) (cl-defgeneric jm_adjustFrameToAngle_1 (this p1)))
(cl-defmethod jm_adjustFrameToAngle_1 ((this RotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_adjustFrame_1 this (jm_getValue_0 l_angle)))))

    
(unless (fboundp 'jm_adjustFrame_1) (cl-defgeneric jm_adjustFrame_1 (this p1)))
(cl-defmethod jm_adjustFrame_1 ((this RotationAnimation) l_angle)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this (jm_getFrameForAngle_2 (JR.lexicalField this 'f_frameUtil) l_angle (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo)))))))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_getAngleInfoP_0) (cl-defgeneric jm_getAngleInfoP_0 (this)))
(cl-defmethod jm_getAngleInfoP_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleInfo)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this RotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.superCall (quote IndexedAnimation) (function jm_toString_0) this)) "circularIndexUtil: ") (jm_toString_0 (JR.lexicalField this 'f_circularIndexUtil))) "angleInfo: ") (jm_toString_0 (JR.lexicalField this 'f_angleInfo))))))))
(JR.inheritStatics "RotationAnimation" "IndexedAnimation")
(JR.inheritStatics "RotationAnimation" "RotationAnimationInterface")


(JR.classPackage "RotationAnimation" "org.allbinary.animation")

