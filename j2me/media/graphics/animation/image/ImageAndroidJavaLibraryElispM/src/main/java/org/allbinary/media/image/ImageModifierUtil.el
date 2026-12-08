;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.image

(defclass ImageModifierUtil (JObject)
  ((f_paint :initform nil)))

(defun ImageModifierUtil.jnew_0 ()
  (let ((this (make-instance 'ImageModifierUtil)))
    (ImageModifierUtil.jinit_0 this)
    this))

(defun ImageModifierUtil.jinit_0 (this)
    (setf (slot-value this 'f_paint) (Paint.jnew_1 (Paint.jstatic_ANTI_ALIAS_FLAG)))
  this)

    
(defun ImageModifierUtil.jm_getInstanceOrCreate_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageModifierUtil.jnew_0)))))

    
(unless (fboundp 'jm_setColor_4) (cl-defgeneric jm_setColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_setColorFilter_1 (JR.lexicalField this 'f_paint) (PorterDuffColorFilter.jnew_2 (jm_intValue_0 l_basicColor) (slot-value (PorterDuff.jstatic_Mode) 'f_SRC_IN))))))

    
(unless (fboundp 'jm_changeColor_4) (cl-defgeneric jm_changeColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_changeColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_setColorFilter_1 (JR.lexicalField this 'f_paint) (PorterDuffColorFilter.jnew_2 (jm_intValue_0 l_basicColor) (slot-value (PorterDuff.jstatic_Mode) 'f_SRC_IN))))))

    
(unless (fboundp 'jm_setAlpha_4) (cl-defgeneric jm_setAlpha_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlpha_4 ((this ImageModifierUtil) l_originalImage l_image l_imageIndex l_alphaInt)
  (let ()
    (cl-block jreturn
        (if (/= l_alphaInt (jm_getAlpha_0 (JR.lexicalField this 'f_paint)))
            (progn
            (jm_setAlpha_1 (JR.lexicalField this 'f_paint) l_alphaInt))))))

    
(unless (fboundp 'jm_getImageArray_1) (cl-defgeneric jm_getImageArray_1 (this p1)))
(cl-defmethod jm_getImageArray_1 ((this ImageModifierUtil) l_originalImageArray)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_originalImageArray))))

    
(unless (fboundp 'jm_handleImage_3) (cl-defgeneric jm_handleImage_3 (this p1 p2 p3)))
(cl-defmethod jm_handleImage_3 ((this ImageModifierUtil) l_imageArray l_index l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this ImageModifierUtil))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ImageModifierUtil" "org.allbinary.media.image")

