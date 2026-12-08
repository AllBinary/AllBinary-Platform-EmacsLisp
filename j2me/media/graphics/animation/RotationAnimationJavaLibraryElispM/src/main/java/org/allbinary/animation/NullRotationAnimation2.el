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

(defclass NullRotationAnimation2 (NullRotationAnimation)
  ())

    
(defun NullRotationAnimation2.jnew_0 ()
  (let ((this (make-instance 'NullRotationAnimation2)))
    (NullRotationAnimation2.jinit_0 this)
    this))

(defun NullRotationAnimation2.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "NullRotationAnimation" 3 this (AngleInfo.jm_getInstance_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.jm_createInstance_1 4) (IndexedAnimationBehavior.jnew_2 1 250)) nil)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this NullRotationAnimation2) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullRotationAnimation2" "NullRotationAnimation")


(JR.classPackage "NullRotationAnimation2" "org.allbinary.animation")

