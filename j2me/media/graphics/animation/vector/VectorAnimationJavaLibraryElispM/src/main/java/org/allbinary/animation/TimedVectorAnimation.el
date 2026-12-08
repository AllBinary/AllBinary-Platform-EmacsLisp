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

(defclass TimedVectorAnimation (VectorAnimation)
  ((f_timeElapsedHelper :initform nil)))

    
(defun TimedVectorAnimation.jnew_3 (l_currentPoints l_basicColor l_animationBehavior)
  (let ((this (make-instance 'TimedVectorAnimation)))
    (TimedVectorAnimation.jinit_3 this l_currentPoints l_basicColor l_animationBehavior)
    this))

(defun TimedVectorAnimation.jinit_3 (this l_currentPoints l_basicColor l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "VectorAnimation" 3 this l_currentPoints l_basicColor l_animationBehavior)
    (setf (slot-value this 'f_timeElapsedHelper) (TimeDelayHelper.jnew_1 200)) nil)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this TimedVectorAnimation))
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeElapsedHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (JR.superCall (quote VectorAnimation) (function jm_nextFrame_0) this))))))
(JR.inheritStatics "TimedVectorAnimation" "VectorAnimation")


(JR.classPackage "TimedVectorAnimation" "org.allbinary.animation")

