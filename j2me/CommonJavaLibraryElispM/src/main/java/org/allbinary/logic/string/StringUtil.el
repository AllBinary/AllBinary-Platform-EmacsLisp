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
;;;; package org.allbinary.logic.string

(defclass StringUtil (JObject)
  ((f_INIT_STRING :initform nil)
   (f_NULL_STRING :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_ONE_EMPTY_STRING_ARRAY :initform nil)
   (f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS :initform nil)
   (f_stringArray :initform nil)))

(defvar StringUtil.jcell_instance :jnone)
(defun StringUtil.jstatic_instance ()
  (when (eq StringUtil.jcell_instance :jnone) (setq StringUtil.jcell_instance nil) (setq StringUtil.jcell_instance (StringUtil.jnew_0)))
  StringUtil.jcell_instance)
(defun StringUtil.jset_instance (value) (setq StringUtil.jcell_instance value))
(gv-define-simple-setter StringUtil.jstatic_instance StringUtil.jset_instance)

    
(defun StringUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StringUtil.jstatic_instance)))))

    
(defun StringUtil.jnew_0 ()
  (let ((this (make-instance 'StringUtil)))
    (StringUtil.jinit_0 this)
    this))

(defun StringUtil.jinit_0 (this)
    (setf (slot-value this 'f_INIT_STRING) (JR.newString ""))
    (setf (slot-value this 'f_NULL_STRING) "null")
    (setf (slot-value this 'f_EMPTY_STRING) "")
    (setf (slot-value this 'f_ONE_EMPTY_STRING_ARRAY) (vector (JR.lexicalField this 'f_EMPTY_STRING)))
    (setf (slot-value this 'f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS) (JR.newArray nil 0 0))
    (setf (slot-value this 'f_stringArray) (JR.newArray nil 0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getNonNull_1) (cl-defgeneric jm_getNonNull_1 (this p1)))
(cl-defmethod jm_getNonNull_1 ((this StringUtil) l_string)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_string))))

    
(unless (fboundp 'jm_getArrayInstance_0) (cl-defgeneric jm_getArrayInstance_0 (this)))
(cl-defmethod jm_getArrayInstance_0 ((this StringUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_stringArray)))))

    
(unless (fboundp 'jm_count_2) (cl-defgeneric jm_count_2 (this p1 p2)))
(cl-defmethod jm_count_2 ((this StringUtil) l_string l_aChar)
  (let (l_count l_size l_index)
    (cl-block jreturn
        (setf l_count 0)
        (setf l_size (length l_string))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (= (JR.charAt l_string l_index) l_aChar)
                (progn
                (setf l_count (JR.i32 (+ l_count 1))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_count))))

    
(unless (fboundp 'jm_toString_1) (cl-defgeneric jm_toString_1 (this p1)))
(cl-defmethod jm_toString_1 ((this StringUtil) l_anyType)
  (let ()
    (cl-block jreturn
        (if (not (null l_anyType))
            (progn
            (cl-return-from jreturn (JR.toString l_anyType)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_NULL_STRING)))))))


(JR.classPackage "StringUtil" "org.allbinary.logic.string")

