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

(defclass NumberTextFieldItemValidator (ValidatorBase)
  ((f_textFieldItem :initform nil)
   (f_min :initform 0)
   (f_max :initform 0)
   (f_maxChars :initform 0)))

    
(defun NumberTextFieldItemValidator.jnew_4 (l_textFieldItem l_maxChars l_min l_max)
  (let ((this (make-instance 'NumberTextFieldItemValidator)))
    (NumberTextFieldItemValidator.jinit_4 this l_textFieldItem l_maxChars l_min l_max)
    this))

(defun NumberTextFieldItemValidator.jinit_4 (this l_textFieldItem l_maxChars l_min l_max)
  (JR.superInit "ValidatorBase" 0 this)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_textFieldItem) l_textFieldItem)
        (setf (JR.lexicalField this 'f_min) l_min)
        (setf (JR.lexicalField this 'f_max) l_max)
        (setf (JR.lexicalField this 'f_maxChars) l_maxChars)))
  this)

    
(unless (fboundp 'jm_isNumberValid_1) (cl-defgeneric jm_isNumberValid_1 (this p1)))
(cl-defmethod jm_isNumberValid_1 ((this NumberTextFieldItemValidator) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE)))))

    
(unless (fboundp 'jm_toNumberVector_1) (cl-defgeneric jm_toNumberVector_1 (this p1)))
(cl-defmethod jm_toNumberVector_1 ((this NumberTextFieldItemValidator) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this NumberTextFieldItemValidator))
  (let (l_result l_string l_textLength)
    (cl-block jreturn
        (setf l_result (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE))
        (setf l_string (jm_getString_0 (JR.lexicalField this 'f_textFieldItem)))
        (setf l_textLength (length l_string))
        (if (and (> l_textLength 0) (< l_textLength (JR.lexicalField this 'f_maxChars)))
            (progn
            (condition-case jcaught (progn
                (Integer.jm_parseInt_1 (jm_getString_0 (JR.lexicalField this 'f_textFieldItem)))) (error (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((l_e (JR.caught jcaught)))
                (setf l_result (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))) (t (signal (car jcaught) (cdr jcaught)))))))
            (progn
            (if (< l_textLength 1)
                (progn
                (setf l_result (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
                (if (> l_textLength (JR.lexicalField this 'f_maxChars))
                (progn
                (setf l_result (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_toList_0) (cl-defgeneric jm_toList_0 (this)))
(cl-defmethod jm_toList_0 ((this NumberTextFieldItemValidator))
  (let (l_list l_string l_textLength l_label l_name l_smallIntegerSingletonFactory l_stringMaker l_number)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_string (jm_getString_0 (JR.lexicalField this 'f_textFieldItem)))
        (setf l_textLength (length l_string))
        (setf l_label (jm_getLabel_0 (JR.lexicalField this 'f_textFieldItem)))
        (setf l_name (JR.substring l_label 0 (JR.i32 (- (length l_label) 2))))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_stringMaker (StringMaker.jnew_0))
        (if (and (> l_textLength 0) (< l_textLength (JR.lexicalField this 'f_maxChars)))
            (progn
            (condition-case jcaught (progn
                (setf l_number (jm_createInstance_1 l_smallIntegerSingletonFactory (Integer.jm_parseInt_1 (jm_getString_0 (JR.lexicalField this 'f_textFieldItem)))))
                (if (> (jm_intValue_0 l_number) (JR.lexicalField this 'f_min))
                    (progn
                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                    (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_name) " is to small"))))
                    (if (> (jm_intValue_0 l_number) (JR.lexicalField this 'f_max))
                    (progn
                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                    (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_name) " is to large"))))))) (error (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((l_e (JR.caught jcaught)))
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_name) " is not a number"))))) (t (signal (car jcaught) (cdr jcaught)))))))
            (progn
            (if (< l_textLength 1)
                (progn
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_name) " is to short"))))
                (if (> l_textLength (JR.lexicalField this 'f_maxChars))
                (progn
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_add_1 l_list (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_name) " is to long"))))))))
        (cl-return-from jreturn l_list))))
(JR.inheritStatics "NumberTextFieldItemValidator" "ValidatorBase")


(JR.classPackage "NumberTextFieldItemValidator" "org.allbinary.graphics.form.item.validation")

