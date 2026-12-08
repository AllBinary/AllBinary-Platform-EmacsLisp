;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary

;Android
(defclass TsUtil (JObject)
  ())

(defvar TsUtil.jcell_instance :jnone)
(defun TsUtil.jstatic_instance ()
  (when (eq TsUtil.jcell_instance :jnone) (setq TsUtil.jcell_instance nil) (setq TsUtil.jcell_instance (TsUtil.jnew_0)))
  TsUtil.jcell_instance)
(defun TsUtil.jset_instance (value) (setq TsUtil.jcell_instance value))
(gv-define-simple-setter TsUtil.jstatic_instance TsUtil.jset_instance)

(defun TsUtil.jnew_0 ()
  (let ((this (make-instance 'TsUtil)))
    (TsUtil.jinit_0 this)
    this))

(defun TsUtil.jinit_0 (this)
  this)

    
(defun TsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_longBitsToDouble_1) (cl-defgeneric jm_longBitsToDouble_1 (this p1)))
(cl-defmethod jm_longBitsToDouble_1 ((this TsUtil) l_bits)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Double.jm_longBitsToDouble_1 l_bits)))))

    
(unless (fboundp 'jm_intBitsToFloat_1) (cl-defgeneric jm_intBitsToFloat_1 (this p1)))
(cl-defmethod jm_intBitsToFloat_1 ((this TsUtil) l_bits)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Float.jm_intBitsToFloat_1 l_bits)))))

    
(unless (fboundp 'jm_hashCode_1) (cl-defgeneric jm_hashCode_1 (this p1)))
(cl-defmethod jm_hashCode_1 ((this TsUtil) l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_hashCode_0 l_anyType)))))

    
(unless (fboundp 'jm_waitFor_2) (cl-defgeneric jm_waitFor_2 (this p1 p2)))
(cl-defmethod jm_waitFor_2 ((this TsUtil) l_any l_timeoutMillis)
  (let (l_anyType)
    (cl-block jreturn
        (setf l_anyType l_any)
        (jm_wait_1 l_anyType l_timeoutMillis))))

    
(unless (fboundp 'jm_getRecord_2) (cl-defgeneric jm_getRecord_2 (this p1 p2)))
(cl-defmethod jm_getRecord_2 ((this TsUtil) l_anyType l_recordId)
  (let (l_recordStore l_data)
    (cl-block jreturn
        (setf l_recordStore l_anyType)
        (setf l_data nil)
        (JR.withMonitor (this)
            (setf l_data (JR.tagArray "B" (JR.newArray 0 (jm_getRecordSize_1 l_recordStore l_recordId))))
            (jm_getRecord_3 l_recordStore l_recordId l_data 0))
        (cl-return-from jreturn (if (< (length l_data) 1) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY) l_data)))))

    
(unless (fboundp 'jm_compareTo_2) (cl-defgeneric jm_compareTo_2 (this p1 p2)))
(cl-defmethod jm_compareTo_2 ((this TsUtil) l_a l_b)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.compareTo l_a l_b)))))

    
(unless (fboundp 'jm_equalIgnoreCase_2) (cl-defgeneric jm_equalIgnoreCase_2 (this p1 p2)))
(cl-defmethod jm_equalIgnoreCase_2 ((this TsUtil) l_a l_b)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.equalsIgnoreCase l_a l_b)))))

    
(unless (fboundp 'jm_equalsNotstring_2) (cl-defgeneric jm_equalsNotstring_2 (this p1 p2)))
(cl-defmethod jm_equalsNotstring_2 ((this TsUtil) l_anyType l_object2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_equals_1 l_anyType l_object2)))))

    
(unless (fboundp 'jm_getClassClassLoader_1) (cl-defgeneric jm_getClassClassLoader_1 (this p1)))
(cl-defmethod jm_getClassClassLoader_1 ((this TsUtil) l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getClassLoader_0 (JR.className l_anyType))))))

    
(unless (fboundp 'jm_toNumberFromChar_1) (cl-defgeneric jm_toNumberFromChar_1 (this p1)))
(cl-defmethod jm_toNumberFromChar_1 ((this TsUtil) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 l_value)))))

    
(unless (fboundp 'jm_toNumber_1) (cl-defgeneric jm_toNumber_1 (this p1)))
(cl-defmethod jm_toNumber_1 ((this TsUtil) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_value))))

    
(unless (fboundp 'jm_getByteArray_1) (cl-defgeneric jm_getByteArray_1 (this p1)))
(cl-defmethod jm_getByteArray_1 ((this TsUtil) l_string)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.getBytes l_string)))))

    
(unless (fboundp 'jm_isItemListener_1) (cl-defgeneric jm_isItemListener_1 (this p1)))
(cl-defmethod jm_isItemListener_1 ((this TsUtil) l_owner)
  (let ()
    (cl-block jreturn
        (if (JR.instanceOf l_owner 'Form)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_gc_0) (cl-defgeneric jm_gc_0 (this)))
(cl-defmethod jm_gc_0 ((this TsUtil))
  (let ()
    (cl-block jreturn
        (System.jm_gc_0))))


(JR.classPackage "TsUtil" "org.allbinary")

