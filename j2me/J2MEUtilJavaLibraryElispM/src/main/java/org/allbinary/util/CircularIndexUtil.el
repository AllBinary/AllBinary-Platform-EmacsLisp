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
;;;; package org.allbinary.util

(defclass CircularIndexUtil (JObject)
  ((f_index :initform 0)
   (f_lastIndex :initform 0)
   (f_size :initform 0)))

(defvar CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL :jnone)
(defun CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL ()
  (when (eq CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL :jnone) (setq CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL nil) (setq CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL (CircularIndexUtil.jnew_2 0 0)))
  CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL)
(defun CircularIndexUtil.jset_NULL_CIRCULAR_INDEX_UTIL (value) (setq CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL value))
(gv-define-simple-setter CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL CircularIndexUtil.jset_NULL_CIRCULAR_INDEX_UTIL)

    
(defun CircularIndexUtil.jnew_2 (l_index l_size)
  (let ((this (make-instance 'CircularIndexUtil)))
    (CircularIndexUtil.jinit_2 this l_index l_size)
    this))

(defun CircularIndexUtil.jinit_2 (this l_index l_size)
    (setf (slot-value this 'f_index) 0)
    (setf (slot-value this 'f_lastIndex) 0)
    (setf (slot-value this 'f_size) 0)
  (let ()
    (cl-block jreturn
        (jm_setSize_1 this l_size)
        (jm_setIndex_1 this l_index)))
  this)

    
(unless (fboundp 'jm_next_0) (cl-defgeneric jm_next_0 (this)))
(cl-defmethod jm_next_0 ((this CircularIndexUtil))
  (let ()
    (cl-block jreturn
        (if (>= (JR.lexicalField this 'f_index) (JR.lexicalField this 'f_lastIndex))
            (progn
            (setf (JR.lexicalField this 'f_index) 0))
            (progn
            (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1)))))
        (cl-return-from jreturn (JR.lexicalField this 'f_index)))))

    
(unless (fboundp 'jm_previous_0) (cl-defgeneric jm_previous_0 (this)))
(cl-defmethod jm_previous_0 ((this CircularIndexUtil))
  (let ()
    (cl-block jreturn
        (if (< (JR.lexicalField this 'f_index) 1)
            (progn
            (setf (JR.lexicalField this 'f_index) (JR.lexicalField this 'f_lastIndex)))
            (progn
            (setf (JR.lexicalField this 'f_index) (JR.i32 (- (JR.lexicalField this 'f_index) 1)))))
        (cl-return-from jreturn (JR.lexicalField this 'f_index)))))

    
(unless (fboundp 'jm_setIndex_1) (cl-defgeneric jm_setIndex_1 (this p1)))
(cl-defmethod jm_setIndex_1 ((this CircularIndexUtil) l_index)
  (let ()
    (cl-block jreturn
        (if (> l_index (JR.lexicalField this 'f_lastIndex))
            (progn
            (cl-return-from jreturn)))
        (setf (JR.lexicalField this 'f_index) l_index))))

    
(unless (fboundp 'jm_getIndex_0) (cl-defgeneric jm_getIndex_0 (this)))
(cl-defmethod jm_getIndex_0 ((this CircularIndexUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_index)))))

    
(defun CircularIndexUtil.jm_createInstance_1 (l_max)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CircularIndexUtil.jnew_2 0 l_max)))))

    
(defun CircularIndexUtil.jm_createInstanceAt_2 (l_index l_max)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CircularIndexUtil.jnew_2 l_index l_max)))))

    
(unless (fboundp 'jm_setSize_1) (cl-defgeneric jm_setSize_1 (this p1)))
(cl-defmethod jm_setSize_1 ((this CircularIndexUtil) l_size)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_size) l_size)
        (setf (JR.lexicalField this 'f_lastIndex) (JR.i32 (- l_size 1)))
        (setf (JR.lexicalField this 'f_index) 0))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this CircularIndexUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_size)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CircularIndexUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL)) (JR.lexicalField this 'f_index)) "lastIndex: ") (JR.lexicalField this 'f_lastIndex)) "size: ") (JR.lexicalField this 'f_size)))))))


(JR.classPackage "CircularIndexUtil" "org.allbinary.util")

