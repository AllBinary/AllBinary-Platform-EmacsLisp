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
;;;; package org.allbinary.animation.image

(defclass AdjustedImageBaseRotationAnimation (ImageBaseRotationAnimation)
  ((f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun AdjustedImageBaseRotationAnimation.jnew_6 (l_image l_angleInfo l_totalAngle l_dx l_dy l_animationBehavior)
  (let ((this (make-instance 'AdjustedImageBaseRotationAnimation)))
    (AdjustedImageBaseRotationAnimation.jinit_6 this l_image l_angleInfo l_totalAngle l_dx l_dy l_animationBehavior)
    this))

(defun AdjustedImageBaseRotationAnimation.jinit_6 (this l_image l_angleInfo l_totalAngle l_dx l_dy l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageBaseRotationAnimation" 4 this l_image l_angleInfo l_totalAngle l_animationBehavior)
    
     nil)
        (jm_init_2 this l_dx l_dy)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this AdjustedImageBaseRotationAnimation) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AdjustedImageBaseRotationAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageBaseRotationAnimation) (function jm_paintXY_3) this l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_dx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_dy))))))))
(JR.inheritStatics "AdjustedImageBaseRotationAnimation" "ImageBaseRotationAnimation")


(JR.classPackage "AdjustedImageBaseRotationAnimation" "org.allbinary.animation.image")

