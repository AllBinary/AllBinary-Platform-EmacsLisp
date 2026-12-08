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

;TWB - Adjustments should be done in the resource creation and not at the animation level
(defclass AdjustedImageArrayRotationAnimation (ImageArrayRotationAnimation)
  ((f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun AdjustedImageArrayRotationAnimation.jm_createAdjustedImageArrayRotationAnimationInfo_2 (l_anyType l_animationBehavior)
  (let (l_imageRotationAnimationInfo)
    (cl-block jreturn
        (setf l_imageRotationAnimationInfo l_anyType)
        (cl-return-from jreturn (AdjustedImageArrayRotationAnimation.jnew_6 (jm_getImageArray_0 l_imageRotationAnimationInfo) (jm_getAngleInfoP_0 l_imageRotationAnimationInfo) (jm_getTotalAngle_0 l_imageRotationAnimationInfo) (jm_getDx_0 l_imageRotationAnimationInfo) (jm_getDy_0 l_imageRotationAnimationInfo) l_animationBehavior)))))

    
(defun AdjustedImageArrayRotationAnimation.jm_createAnimation_4 (l_imageArray l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdjustedImageArrayRotationAnimation.jnew_6 l_imageArray l_angleInfo l_totalAngle (JR.i32 (- (ash (jm_getWidth_0 (aref l_imageArray 0)) (- (logand 2 31))))) (JR.i32 (- (ash (jm_getHeight_0 (aref l_imageArray 0)) (- (logand 2 31))))) l_animationBehavior)))))

    
(defun AdjustedImageArrayRotationAnimation.jnew_6 (l_imageArray l_angleInfo l_totalAngle l_dx l_dy l_animationBehavior)
  (let ((this (make-instance 'AdjustedImageArrayRotationAnimation)))
    (AdjustedImageArrayRotationAnimation.jinit_6 this l_imageArray l_angleInfo l_totalAngle l_dx l_dy l_animationBehavior)
    this))

(defun AdjustedImageArrayRotationAnimation.jinit_6 (this l_imageArray l_angleInfo l_totalAngle l_dx l_dy l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageArrayRotationAnimation" 4 this l_imageArray l_angleInfo l_totalAngle l_animationBehavior)
    
     nil)
        (jm_init_2 this l_dx l_dy)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this AdjustedImageArrayRotationAnimation) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (jm_setDx_1 this l_dx)
        (jm_setDy_1 this l_dy))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this AdjustedImageArrayRotationAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageArrayRotationAnimation) (function jm_paintXY_3) this l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_dx))) (JR.i32 (+ l_y (JR.lexicalField this 'f_dy)))))))

    
(unless (fboundp 'jm_setDx_1) (cl-defgeneric jm_setDx_1 (this p1)))
(cl-defmethod jm_setDx_1 ((this AdjustedImageArrayRotationAnimation) l_dx)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dx) l_dx))))

    
(unless (fboundp 'jm_getDx_0) (cl-defgeneric jm_getDx_0 (this)))
(cl-defmethod jm_getDx_0 ((this AdjustedImageArrayRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dx)))))

    
(unless (fboundp 'jm_setDy_1) (cl-defgeneric jm_setDy_1 (this p1)))
(cl-defmethod jm_setDy_1 ((this AdjustedImageArrayRotationAnimation) l_dy)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dy) l_dy))))

    
(unless (fboundp 'jm_getDy_0) (cl-defgeneric jm_getDy_0 (this)))
(cl-defmethod jm_getDy_0 ((this AdjustedImageArrayRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dy)))))
(JR.inheritStatics "AdjustedImageArrayRotationAnimation" "ImageArrayRotationAnimation")


(JR.classPackage "AdjustedImageArrayRotationAnimation" "org.allbinary.animation.image")

