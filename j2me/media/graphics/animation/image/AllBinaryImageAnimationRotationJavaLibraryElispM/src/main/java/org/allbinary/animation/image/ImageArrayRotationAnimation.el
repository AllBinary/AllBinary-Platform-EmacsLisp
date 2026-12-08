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

(defclass ImageArrayRotationAnimation (ImageArrayBaseRotationAnimation)
  ((f_expectedTotalFrames :initform 0)))

    
(defun ImageArrayRotationAnimation.jm_createAnimation_2 (l_anyType l_animationBehavior)
  (let (l_imageRotationAnimationInfo)
    (cl-block jreturn
        (setf l_imageRotationAnimationInfo l_anyType)
        (cl-return-from jreturn (ImageArrayRotationAnimation.jnew_4 (jm_getImageArray_0 l_imageRotationAnimationInfo) (jm_getAngleInfoP_0 l_imageRotationAnimationInfo) (jm_getTotalAngle_0 l_imageRotationAnimationInfo) l_animationBehavior)))))

    
(defun ImageArrayRotationAnimation.jnew_4 (l_imageArray l_angleInfo l_totalAngle l_animationBehavior)
  (let ((this (make-instance 'ImageArrayRotationAnimation)))
    (ImageArrayRotationAnimation.jinit_4 this l_imageArray l_angleInfo l_totalAngle l_animationBehavior)
    this))

(defun ImageArrayRotationAnimation.jinit_4 (this l_imageArray l_angleInfo l_totalAngle l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageArrayBaseRotationAnimation" 3 this l_imageArray l_angleInfo l_animationBehavior)
     nil)
        (jm_initImageArray_3 this l_imageArray l_angleInfo l_totalAngle)))
  this)

    
(unless (fboundp 'jm_initImageArray_3) (cl-defgeneric jm_initImageArray_3 (this p1 p2 p3)))
(cl-defmethod jm_initImageArray_3 ((this ImageArrayRotationAnimation) l_imageArray l_angleInfo l_totalAngle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_expectedTotalFrames) (JR.idiv l_totalAngle (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo))))))
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) 0)
        (if (/= (JR.lexicalField this 'f_expectedTotalFrames) (jm_getSize_0 this))
            (progn
            (JR.throw (JR.newException "Exception" "Wrong Number of Frames")))))))

    
(unless (fboundp 'jm_setImageArray_1) (cl-defgeneric jm_setImageArray_1 (this p1)))
(cl-defmethod jm_setImageArray_1 ((this ImageArrayRotationAnimation) l_imageArray)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageArrayBaseRotationAnimation) (function jm_setImageArray_1) this l_imageArray)
        (jm_adjustAngle_1 (JR.lexicalField this 'f_angleInfo) 0))))
(JR.inheritStatics "ImageArrayRotationAnimation" "ImageArrayBaseRotationAnimation")


(JR.classPackage "ImageArrayRotationAnimation" "org.allbinary.animation.image")

