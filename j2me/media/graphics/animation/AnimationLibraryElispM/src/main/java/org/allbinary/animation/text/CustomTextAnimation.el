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
;;;; package org.allbinary.animation.text

(defclass CustomTextAnimation (TextAnimation)
  ((f_fontDebugFactory :initform nil)
   (f_fontSize :initform 0)
   (f_font :initform nil)
   (f_lastText :initform nil)
   (f_hasChanged :initform nil)
   (f_textWidth :initform 0)))

(JR.registerInterfaces (quote CustomTextAnimation) (quote (TextInterface )))

    
(defun CustomTextAnimation.jnew_3 (l_text l_fontSize l_animationBehavior)
  (let ((this (make-instance 'CustomTextAnimation)))
    (CustomTextAnimation.jinit_3 this l_text l_fontSize l_animationBehavior)
    this))

(defun CustomTextAnimation.jinit_3 (this l_text l_fontSize l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TextAnimation" 2 this l_text l_animationBehavior)
    (setf (slot-value this 'f_fontDebugFactory) (FontDebugFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_lastText) (slot-value (StringUtil.jm_getInstance_0) 'f_INIT_STRING))
    (setf (slot-value this 'f_hasChanged) t)
     nil)
        (setf (JR.lexicalField this 'f_fontSize) l_fontSize)
        (setf (JR.lexicalField this 'f_font) (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) l_fontSize))))
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CustomTextAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_existingFont)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_existingFont (jm_getFont_0 l_graphics))
        (jm_setFont_2 (JR.lexicalField this 'f_fontDebugFactory) (JR.lexicalField this 'f_font) l_graphics)
        (JR.superCall (quote TextAnimation) (function jm_paintXYNoUpdate_3) this l_graphics l_x l_y)
        (jm_setFont_2 (JR.lexicalField this 'f_fontDebugFactory) l_existingFont l_graphics)))))

    
(unless (fboundp 'jm_setScale_2) (cl-defgeneric jm_setScale_2 (this p1 p2)))
(cl-defmethod jm_setScale_2 ((this CustomTextAnimation) l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn
        (if (/= l_scaleX l_scaleY)
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (setf (JR.lexicalField this 'f_hasChanged) t)
        (setf (JR.lexicalField this 'f_font) (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (JR.i32 (* (float (JR.lexicalField this 'f_fontSize)) l_scaleX)))))))

    
(unless (fboundp 'jm_setTextWithOnMeasure_2) (cl-defgeneric jm_setTextWithOnMeasure_2 (this p1 p2)))
(cl-defmethod jm_setTextWithOnMeasure_2 ((this CustomTextAnimation) l_text l_textChangeListener)
  (if (or (and l_textChangeListener (with-no-warnings (cl-next-method-p)) (cl-find-class 'TextChangeListener) (not (JR.instanceOf l_textChangeListener 'TextChangeListener)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote TextAnimation) (function jm_setTextWithOnMeasure_2) this l_text l_textChangeListener)))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this CustomTextAnimation) l_text)
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_lastText) l_text))
            (progn
            (setf (JR.lexicalField this 'f_hasChanged) t)
            (setf (JR.lexicalField this 'f_lastText) l_text)
            (JR.superCall (quote TextAnimation) (function jm_setText_1) this l_text))))))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this CustomTextAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastText)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this CustomTextAnimation))
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_hasChanged)
            (progn
            (setf (JR.lexicalField this 'f_textWidth) (jm_stringWidth_1 (JR.lexicalField this 'f_font) (aref (JR.lexicalField this 'f_textArrayP) 0)))
            (setf (JR.lexicalField this 'f_hasChanged) nil)))
        (cl-return-from jreturn (JR.lexicalField this 'f_textWidth)))))

    
(unless (fboundp 'jm_getFontHeight_0) (cl-defgeneric jm_getFontHeight_0 (this)))
(cl-defmethod jm_getFontHeight_0 ((this CustomTextAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_font))))))
(JR.inheritStatics "CustomTextAnimation" "TextAnimation")
(JR.inheritStatics "CustomTextAnimation" "TextInterface")


(JR.classPackage "CustomTextAnimation" "org.allbinary.animation.text")

