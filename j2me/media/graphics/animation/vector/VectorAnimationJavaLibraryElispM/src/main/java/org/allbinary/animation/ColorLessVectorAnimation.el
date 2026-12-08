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

(defclass ColorLessVectorAnimation (VectorAnimation)
  ())

    
(defun ColorLessVectorAnimation.jnew_2 (l_currentPoints l_animationBehavior)
  (let ((this (make-instance 'ColorLessVectorAnimation)))
    (ColorLessVectorAnimation.jinit_2 this l_currentPoints l_animationBehavior)
    this))

(defun ColorLessVectorAnimation.jinit_2 (this l_currentPoints l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "VectorAnimation" 3 this l_currentPoints (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE) l_animationBehavior) nil)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ColorLessVectorAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintVectors_3 this l_graphics l_x l_y)))))
(JR.inheritStatics "ColorLessVectorAnimation" "VectorAnimation")


(JR.classPackage "ColorLessVectorAnimation" "org.allbinary.animation")

