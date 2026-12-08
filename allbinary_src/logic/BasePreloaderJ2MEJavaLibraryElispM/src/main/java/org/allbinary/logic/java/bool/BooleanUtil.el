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
;;;; package org.allbinary.logic.java.bool

(defclass BooleanUtil (JObject)
  ((f_tsUtil :initform nil)))

(defvar BooleanUtil.jcell_instance :jnone)
(defun BooleanUtil.jstatic_instance ()
  (when (eq BooleanUtil.jcell_instance :jnone) (setq BooleanUtil.jcell_instance nil) (setq BooleanUtil.jcell_instance (BooleanUtil.jnew_0)))
  BooleanUtil.jcell_instance)
(defun BooleanUtil.jset_instance (value) (setq BooleanUtil.jcell_instance value))
(gv-define-simple-setter BooleanUtil.jstatic_instance BooleanUtil.jset_instance)

    
(defun BooleanUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BooleanUtil.jstatic_instance)))))

    
(defun BooleanUtil.jnew_0 ()
  (let ((this (make-instance 'BooleanUtil)))
    (BooleanUtil.jinit_0 this)
    this))

(defun BooleanUtil.jinit_0 (this)
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFromString_1) (cl-defgeneric jm_getFromString_1 (this p1)))
(cl-defmethod jm_getFromString_1 ((this BooleanUtil) l_booleanString)
  (let (l_stringValidationUtil l_booleanFactory l_booleanStringLowerCase)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_booleanString)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_booleanStringLowerCase (JR.toLowerCase l_booleanString))
        (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_booleanStringLowerCase (slot-value l_booleanFactory 'f_TRUE_STRING)) 0)
            (progn
            (cl-return-from jreturn t))
            (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_booleanStringLowerCase (slot-value l_booleanFactory 'f_FALSE_STRING)) 0)
            (progn
            (cl-return-from jreturn nil))
            (progn
            (JR.throw (JR.newException "Exception" "Invalid booleanString - Must be true or false"))))))))

    
(unless (fboundp 'jm_isStringBoolean_1) (cl-defgeneric jm_isStringBoolean_1 (this p1)))
(cl-defmethod jm_isStringBoolean_1 ((this BooleanUtil) l_booleanString)
  (let (l_booleanFactory l_booleanStringLowerCase)
    (cl-block jreturn
        (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
        (setf l_booleanStringLowerCase (JR.toLowerCase l_booleanString))
        (if (or (= (JR.compareTo l_booleanStringLowerCase (slot-value l_booleanFactory 'f_TRUE_STRING)) 0) (= (JR.compareTo l_booleanStringLowerCase (slot-value l_booleanFactory 'f_FALSE_STRING)) 0))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toStringFromBooleanArray_1) (cl-defgeneric jm_toStringFromBooleanArray_1 (this p1)))
(cl-defmethod jm_toStringFromBooleanArray_1 ((this BooleanUtil) l_booleanArray)
  (let (l_stringMaker l_size l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_size (length l_booleanArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_appendboolean_1 l_stringMaker (aref l_booleanArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringMaker)))))


(JR.classPackage "BooleanUtil" "org.allbinary.logic.java.bool")

