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
;;;; package org.allbinary.graphics.draw

(defclass KeyValueDrawCharArray (JObject)
  ((f_myFontProcessor :initform nil)
   (f_LABEL :initform nil)
   (f_labelX :initform 0)
   (f_valueX :initform 0)
   (f_value :initform nil)
   (f_len :initform 0)))

(JR.registerInterfaces (quote KeyValueDrawCharArray) (quote (UpdateMyFontInterface )))

    
(defun KeyValueDrawCharArray.jnew_2 (l_label l_x)
  (let ((this (make-instance 'KeyValueDrawCharArray)))
    (KeyValueDrawCharArray.jinit_2 this l_label l_x)
    this))

(defun KeyValueDrawCharArray.jinit_2 (this l_label l_x)
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
    
    
    (setf (slot-value this 'f_value) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_LABEL) l_label)
        (setf (JR.lexicalField this 'f_labelX) l_x)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this KeyValueDrawCharArray) l_graphics)
  (let (l_labelWidth)
    (cl-block jreturn
        (setf l_labelWidth (JR.i32 (- (jm_stringWidth_1 (jm_getFont_0 l_graphics) (JR.lexicalField this 'f_LABEL)) (length (JR.lexicalField this 'f_LABEL)))))
        (setf (JR.lexicalField this 'f_valueX) (JR.i32 (+ l_labelWidth (JR.lexicalField this 'f_labelX))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_2) (cl-defgeneric jm_paint_2 (this p1 p2)))
(cl-defmethod jm_paint_2 ((this KeyValueDrawCharArray) l_graphics l_y)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_LABEL) (JR.lexicalField this 'f_labelX) l_y 0)
        (jm_drawChars_6 l_graphics (JR.lexicalField this 'f_value) 0 (JR.lexicalField this 'f_len) (JR.lexicalField this 'f_valueX) l_y 0))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this KeyValueDrawCharArray) l_value l_len)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) l_value)
        (setf (JR.lexicalField this 'f_len) l_len))))
(JR.inheritStatics "KeyValueDrawCharArray" "UpdateMyFontInterface")


(JR.classPackage "KeyValueDrawCharArray" "org.allbinary.graphics.draw")

