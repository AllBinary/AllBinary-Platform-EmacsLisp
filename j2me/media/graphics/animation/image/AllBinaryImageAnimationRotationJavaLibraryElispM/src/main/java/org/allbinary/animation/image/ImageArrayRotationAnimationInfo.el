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

(defclass ImageArrayRotationAnimationInfo (JObject)
  ((f_imageArray :initform nil)
   (f_angleIncrement :initform 0)
   (f_totalAngle :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun ImageArrayRotationAnimationInfo.jnew_5 (l_imageArray l_angleIncrement l_totalAngle l_dx l_dy)
  (let ((this (make-instance 'ImageArrayRotationAnimationInfo)))
    (ImageArrayRotationAnimationInfo.jinit_5 this l_imageArray l_angleIncrement l_totalAngle l_dx l_dy)
    this))

(defun ImageArrayRotationAnimationInfo.jinit_5 (this l_imageArray l_angleIncrement l_totalAngle l_dx l_dy)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageArray) l_imageArray)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)
        (setf (JR.lexicalField this 'f_totalAngle) l_totalAngle)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_setImageArray_1) (cl-defgeneric jm_setImageArray_1 (this p1)))
(cl-defmethod jm_setImageArray_1 ((this ImageArrayRotationAnimationInfo) l_imageArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageArray) l_imageArray))))

    
(unless (fboundp 'jm_getImageArray_0) (cl-defgeneric jm_getImageArray_0 (this)))
(cl-defmethod jm_getImageArray_0 ((this ImageArrayRotationAnimationInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageArray)))))

    
(unless (fboundp 'jm_getAngleInfoP_0) (cl-defgeneric jm_getAngleInfoP_0 (this)))
(cl-defmethod jm_getAngleInfoP_0 ((this ImageArrayRotationAnimationInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AngleInfo.jm_getInstance_1 (JR.i16 (JR.lexicalField this 'f_angleIncrement)))))))

    
(unless (fboundp 'jm_setTotalAngle_1) (cl-defgeneric jm_setTotalAngle_1 (this p1)))
(cl-defmethod jm_setTotalAngle_1 ((this ImageArrayRotationAnimationInfo) l_totalAngle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalAngle) l_totalAngle))))

    
(unless (fboundp 'jm_getTotalAngle_0) (cl-defgeneric jm_getTotalAngle_0 (this)))
(cl-defmethod jm_getTotalAngle_0 ((this ImageArrayRotationAnimationInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalAngle)))))

    
(unless (fboundp 'jm_setDx_1) (cl-defgeneric jm_setDx_1 (this p1)))
(cl-defmethod jm_setDx_1 ((this ImageArrayRotationAnimationInfo) l_dx)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dx) l_dx))))

    
(unless (fboundp 'jm_getDx_0) (cl-defgeneric jm_getDx_0 (this)))
(cl-defmethod jm_getDx_0 ((this ImageArrayRotationAnimationInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dx)))))

    
(unless (fboundp 'jm_setDy_1) (cl-defgeneric jm_setDy_1 (this p1)))
(cl-defmethod jm_setDy_1 ((this ImageArrayRotationAnimationInfo) l_dy)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dy) l_dy))))

    
(unless (fboundp 'jm_getDy_0) (cl-defgeneric jm_getDy_0 (this)))
(cl-defmethod jm_getDy_0 ((this ImageArrayRotationAnimationInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dy)))))


(JR.classPackage "ImageArrayRotationAnimationInfo" "org.allbinary.animation.image")

