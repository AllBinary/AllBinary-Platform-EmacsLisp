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
;;;; package org.allbinary.animation.text

(defclass CustomTextBoxIndexedAnimationFactory (JObject)
  ((f_logUtil :initform nil)
   (f_scaleProperties :initform nil)
   (f_maxLength :initform 0)))

(JR.registerInterfaces (quote CustomTextBoxIndexedAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun CustomTextBoxIndexedAnimationFactory.jnew_2 (l_fontSize l_maxLength)
  (let ((this (make-instance 'CustomTextBoxIndexedAnimationFactory)))
    (CustomTextBoxIndexedAnimationFactory.jinit_2 this l_fontSize l_maxLength)
    this))

(defun CustomTextBoxIndexedAnimationFactory.jinit_2 (this l_fontSize l_maxLength)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleProperties) (ScaleProperties.jnew_0))
        (setf (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) l_fontSize)
        (setf (JR.lexicalField this 'f_maxLength) l_maxLength)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this CustomTextBoxIndexedAnimationFactory) l_instanceId)
  (let (l_abToGBUtil l_abCanvas l_font l_customTextBox)
    (cl-block jreturn
        (setf l_abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (setf l_abCanvas (slot-value l_abToGBUtil 'f_abCanvas))
        (setf l_font (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_customTextBox (CustomTextBox2.jnew_8 (jm_getCustomCommandListener_0 l_abCanvas) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.lexicalField this 'f_maxLength) (TextField.jstatic_ANY) l_font (jm_getBackgroundBasicColor_0 (jm_getLayerManager_0 l_abCanvas)) (jm_getForegroundBasicColor_0 (jm_getLayerManager_0 l_abCanvas))))
        (cl-return-from jreturn (CustomTextBoxIndexedAnimation.jnew_1 l_customTextBox)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this CustomTextBoxIndexedAnimationFactory) l_scaleProperties)
  (let (l_fontSize)
    (cl-block jreturn
        (setf l_fontSize (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight))
        (setf (JR.lexicalField this 'f_scaleProperties) l_scaleProperties)
        (if (< (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) 6)
            (progn
            (setf (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) l_fontSize))))))
(JR.inheritStatics "CustomTextBoxIndexedAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "CustomTextBoxIndexedAnimationFactory" "org.allbinary.animation.text")

