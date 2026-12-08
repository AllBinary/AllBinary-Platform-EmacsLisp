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

(defclass CustomTextBoxIndexedAnimation (IndexedAnimation)
  ((f_customTextBox :initform nil)
   (f_lastText :initform nil)
   (f_hasChanged :initform nil)
   (f_textChangeListener :initform nil)))

(JR.registerInterfaces (quote CustomTextBoxIndexedAnimation) (quote (RawKeyEventListener UpdateMyFontInterface TextInterface )))

    
(defun CustomTextBoxIndexedAnimation.jnew_1 (l_customTextBox)
  (let ((this (make-instance 'CustomTextBoxIndexedAnimation)))
    (CustomTextBoxIndexedAnimation.jinit_1 this l_customTextBox)
    this))

(defun CustomTextBoxIndexedAnimation.jinit_1 (this l_customTextBox)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    
    (setf (slot-value this 'f_lastText) (slot-value (StringUtil.jm_getInstance_0) 'f_INIT_STRING))
    (setf (slot-value this 'f_hasChanged) t)
    (setf (slot-value this 'f_textChangeListener) (TextChangeListener.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_customTextBox) l_customTextBox)))
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this CustomTextBoxIndexedAnimation) l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_setForegroundBasicColorP_1 (jm_getTextFieldItem_0 (JR.lexicalField this 'f_customTextBox)) l_basicColor))))

    
(unless (fboundp 'jm_setBackgroundBasicColorP_1) (cl-defgeneric jm_setBackgroundBasicColorP_1 (this p1)))
(cl-defmethod jm_setBackgroundBasicColorP_1 ((this CustomTextBoxIndexedAnimation) l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_setBackgroundBasicColorP_1 (jm_getTextFieldItem_0 (JR.lexicalField this 'f_customTextBox)) l_basicColor))))

    
(unless (fboundp 'jm_setTextWithOnMeasure_2) (cl-defgeneric jm_setTextWithOnMeasure_2 (this p1 p2)))
(cl-defmethod jm_setTextWithOnMeasure_2 ((this CustomTextBoxIndexedAnimation) l_text l_textChangeListener)
  (let ()
    (cl-block jreturn
        (jm_setText_1 this l_text)
        (setf (JR.lexicalField this 'f_textChangeListener) l_textChangeListener))))

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this CustomTextBoxIndexedAnimation) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (jm_onMeasure_0 (JR.lexicalField this 'f_textChangeListener))
        (setf (JR.lexicalField this 'f_textChangeListener) (TextChangeListener.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this CustomTextBoxIndexedAnimation) l_text)
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_lastText) l_text))
            (progn
            (setf (JR.lexicalField this 'f_hasChanged) t)
            (setf (JR.lexicalField this 'f_lastText) l_text)
            (jm_setString_1 (jm_getTextFieldItem_0 (JR.lexicalField this 'f_customTextBox)) l_text))))))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this CustomTextBoxIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getString_0 (jm_getTextFieldItem_0 (JR.lexicalField this 'f_customTextBox)))))))

    
(unless (fboundp 'jm_onEventRaw_3) (cl-defgeneric jm_onEventRaw_3 (this p1 p2 p3)))
(cl-defmethod jm_onEventRaw_3 ((this CustomTextBoxIndexedAnimation) l_keyCode l_deviceId l_repeated)
  (let ()
    (cl-block jreturn
        (jm_onEventRaw_3 (JR.lexicalField this 'f_customTextBox) l_keyCode l_deviceId l_repeated))))

    
(unless (fboundp 'jm_getFontHeight_0) (cl-defgeneric jm_getFontHeight_0 (this)))
(cl-defmethod jm_getFontHeight_0 ((this CustomTextBoxIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFontHeight_0 (jm_getTextFieldItem_0 (JR.lexicalField this 'f_customTextBox)))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CustomTextBoxIndexedAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_customTextBox) l_graphics l_x l_y))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this CustomTextBoxIndexedAnimation) l_graphics l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this CustomTextBoxIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote IndexedAnimation) (function jm_getWidth_0) this)))))
(JR.inheritStatics "CustomTextBoxIndexedAnimation" "IndexedAnimation")
(JR.inheritStatics "CustomTextBoxIndexedAnimation" "RawKeyEventListener")
(JR.inheritStatics "CustomTextBoxIndexedAnimation" "UpdateMyFontInterface")
(JR.inheritStatics "CustomTextBoxIndexedAnimation" "TextInterface")


(JR.classPackage "CustomTextBoxIndexedAnimation" "org.allbinary.animation.text")

