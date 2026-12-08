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
;;;; package org.allbinary.animation.image.sprite

(defclass AllBinaryAdjustedSpriteRotationAnimation (AllBinarySpriteRotationAnimation)
  ((f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun AllBinaryAdjustedSpriteRotationAnimation.jnew_5 (l_sprite l_image l_dx l_dy l_animationBehavior)
  (let ((this (make-instance 'AllBinaryAdjustedSpriteRotationAnimation)))
    (AllBinaryAdjustedSpriteRotationAnimation.jinit_5 this l_sprite l_image l_dx l_dy l_animationBehavior)
    this))

(defun AllBinaryAdjustedSpriteRotationAnimation.jinit_5 (this l_sprite l_image l_dx l_dy l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinarySpriteRotationAnimation" 3 this l_sprite l_image l_animationBehavior)
    
     nil)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AllBinaryAdjustedSpriteRotationAnimation) l_g l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) (JR.i32 (+ l_x (JR.lexicalField this 'f_dx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_dy))))
        (jm_paint_1 this l_g))))
(JR.inheritStatics "AllBinaryAdjustedSpriteRotationAnimation" "AllBinarySpriteRotationAnimation")


(JR.classPackage "AllBinaryAdjustedSpriteRotationAnimation" "org.allbinary.animation.image.sprite")

