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

(defclass CustomTextAnimationFactory (JObject)
  ((f_logUtil :initform nil)
   (f_animationBehaviorFactory :initform nil)
   (f_basicColor :initform nil)
   (f_text :initform nil)
   (f_initScaleHeight :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_font :initform nil)
   (f_scaleProperties :initform nil)))

(JR.registerInterfaces (quote CustomTextAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun CustomTextAnimationFactory.jm_createDXY_5 (l_text l_fontSize l_dx l_dy l_animationBehaviorFactory)
  (let (l_customTextAnimationFactory)
    (cl-block jreturn
        (setf l_customTextAnimationFactory (CustomTextAnimationFactory.jnew_3 l_text l_fontSize l_animationBehaviorFactory))
        (setf (slot-value l_customTextAnimationFactory 'f_dx) l_dx)
        (setf (slot-value l_customTextAnimationFactory 'f_dy) l_dy)
        (cl-return-from jreturn l_customTextAnimationFactory))))

    
(defun CustomTextAnimationFactory.jnew_3 (l_text l_fontSize l_animationBehaviorFactory)
  (let ((this (make-instance 'CustomTextAnimationFactory)))
    (CustomTextAnimationFactory.jinit_3 this l_text l_fontSize l_animationBehaviorFactory)
    this))

(defun CustomTextAnimationFactory.jinit_3 (this l_text l_fontSize l_animationBehaviorFactory)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
    
    
    (setf (slot-value this 'f_dx) 0)
    (setf (slot-value this 'f_dy) 0)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleProperties) (ScaleProperties.jnew_0))
        (setf (JR.lexicalField this 'f_text) l_text)
        (setf (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) (JR.i32 (- l_fontSize (JR.idiv l_fontSize 4))))
        (setf (JR.lexicalField this 'f_initScaleHeight) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight))
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)
        (setf (JR.lexicalField this 'f_font) (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (JR.lexicalField this 'f_initScaleHeight)))))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this CustomTextAnimationFactory) l_instanceId)
  (let (l_customTextAnimation)
    (cl-block jreturn
        (setf l_customTextAnimation nil)
        (if (or (/= (JR.lexicalField this 'f_dx) 0) (/= (JR.lexicalField this 'f_dy) 0))
            (progn
            (setf l_customTextAnimation (AdjustCustomTextAnimation.jnew_5 (JR.lexicalField this 'f_text) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) (JR.lexicalField this 'f_dx) (JR.lexicalField this 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (setf l_customTextAnimation (CustomTextAnimation.jnew_3 (JR.lexicalField this 'f_text) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory))))))
        (jm_setBasicColorP_1 l_customTextAnimation (JR.lexicalField this 'f_basicColor))
        (cl-return-from jreturn l_customTextAnimation))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this CustomTextAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this CustomTextAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_stringWidth_1 (JR.lexicalField this 'f_font) (JR.lexicalField this 'f_text))))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this CustomTextAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_font))))))
(JR.inheritStatics "CustomTextAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "CustomTextAnimationFactory" "org.allbinary.animation.text")

