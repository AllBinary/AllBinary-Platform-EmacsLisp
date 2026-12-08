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

(defclass BooleanFactory (JObject)
  ((f_TRUE :initform nil)
   (f_FALSE :initform nil)
   (f_TRUE_STRING :initform nil)
   (f_FALSE_STRING :initform nil)
   (f_YES :initform nil)
   (f_NO :initform nil)))

(defvar BooleanFactory.jcell_instance :jnone)
(defun BooleanFactory.jstatic_instance ()
  (when (eq BooleanFactory.jcell_instance :jnone) (setq BooleanFactory.jcell_instance nil) (setq BooleanFactory.jcell_instance (BooleanFactory.jnew_0)))
  BooleanFactory.jcell_instance)
(defun BooleanFactory.jset_instance (value) (setq BooleanFactory.jcell_instance value))
(gv-define-simple-setter BooleanFactory.jstatic_instance BooleanFactory.jset_instance)

(defun BooleanFactory.jnew_0 ()
  (let ((this (make-instance 'BooleanFactory)))
    (BooleanFactory.jinit_0 this)
    this))

(defun BooleanFactory.jinit_0 (this)
    (setf (slot-value this 'f_TRUE) t)
    (setf (slot-value this 'f_FALSE) nil)
    (setf (slot-value this 'f_TRUE_STRING) (if (JR.lexicalField this 'f_TRUE) "true" "false"))
    (setf (slot-value this 'f_FALSE_STRING) (if (JR.lexicalField this 'f_FALSE) "true" "false"))
    (setf (slot-value this 'f_YES) "yes")
    (setf (slot-value this 'f_NO) "no")
  this)

    
(defun BooleanFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BooleanFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_toStringb_1) (cl-defgeneric jm_toStringb_1 (this p1)))
(cl-defmethod jm_toStringb_1 ((this BooleanFactory) l_bool)
  (let ()
    (cl-block jreturn
        (if l_bool
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_TRUE_STRING)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_FALSE_STRING)))))))


(JR.classPackage "BooleanFactory" "org.allbinary.logic.java.bool")

