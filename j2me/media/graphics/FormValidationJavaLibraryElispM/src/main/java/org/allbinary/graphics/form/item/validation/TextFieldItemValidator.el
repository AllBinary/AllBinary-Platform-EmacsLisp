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
;;;; package org.allbinary.graphics.form.item.validation

(defclass TextFieldItemValidator (ValidatorBase)
  ((f_textFieldItem :initform nil)
   (f_min :initform 0)
   (f_max :initform 0)
   (f_allowOnEmpty :initform nil)))

    
(defun TextFieldItemValidator.jnew_4 (l_textFieldItem l_min l_max l_allowOnEmpty)
  (let ((this (make-instance 'TextFieldItemValidator)))
    (TextFieldItemValidator.jinit_4 this l_textFieldItem l_min l_max l_allowOnEmpty)
    this))

(defun TextFieldItemValidator.jinit_4 (this l_textFieldItem l_min l_max l_allowOnEmpty)
  (JR.superInit "ValidatorBase" 0 this)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_textFieldItem) l_textFieldItem)
        (setf (JR.lexicalField this 'f_min) l_min)
        (setf (JR.lexicalField this 'f_max) l_max)
        (setf (JR.lexicalField this 'f_allowOnEmpty) l_allowOnEmpty)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this TextFieldItemValidator))
  (let (l_booleanFactory l_result l_string l_textLength)
    (cl-block jreturn
        (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
        (setf l_result (slot-value l_booleanFactory 'f_TRUE))
        (setf l_string (jm_getString_0 (JR.lexicalField this 'f_textFieldItem)))
        (setf l_textLength (length l_string))
        (if (or (and (= l_textLength 0) (JR.lexicalField this 'f_allowOnEmpty)) (and (> l_textLength (JR.lexicalField this 'f_min)) (< l_textLength (JR.lexicalField this 'f_max))))
            (progn
            nil)
            (progn
            (if (< l_textLength (JR.lexicalField this 'f_min))
                (progn
                (setf l_result (slot-value l_booleanFactory 'f_FALSE)))
                (if (> l_textLength (JR.lexicalField this 'f_max))
                (progn
                (setf l_result (slot-value l_booleanFactory 'f_FALSE)))))))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_toList_0) (cl-defgeneric jm_toList_0 (this)))
(cl-defmethod jm_toList_0 ((this TextFieldItemValidator))
  (let (l_list l_string l_textLength l_label l_name)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_string (jm_getString_0 (JR.lexicalField this 'f_textFieldItem)))
        (setf l_textLength (length l_string))
        (if (and (> l_textLength (JR.lexicalField this 'f_min)) (< l_textLength (JR.lexicalField this 'f_max)))
            (progn
            nil)
            (progn
            (setf l_label (jm_getLabel_0 (JR.lexicalField this 'f_textFieldItem)))
            (setf l_name (JR.substring l_label 0 (JR.i32 (- (length l_label) 2))))
            (if (< l_textLength (JR.lexicalField this 'f_min))
                (progn
                (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_name) " is to short"))))
                (if (> l_textLength (JR.lexicalField this 'f_max))
                (progn
                (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_name) " is to long"))))))))
        (cl-return-from jreturn l_list))))
(JR.inheritStatics "TextFieldItemValidator" "ValidatorBase")


(JR.classPackage "TextFieldItemValidator" "org.allbinary.graphics.form.item.validation")

