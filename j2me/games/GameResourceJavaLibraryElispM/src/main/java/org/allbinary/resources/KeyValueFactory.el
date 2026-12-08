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
;;;; package org.allbinary.resources

(defclass KeyValueFactory (JObject)
  ((f_MAP :initform nil)))

(defvar KeyValueFactory.jcell_instance :jnone)
(defun KeyValueFactory.jstatic_instance ()
  (when (eq KeyValueFactory.jcell_instance :jnone) (setq KeyValueFactory.jcell_instance nil) (setq KeyValueFactory.jcell_instance (KeyValueFactory.jnew_0)))
  KeyValueFactory.jcell_instance)
(defun KeyValueFactory.jset_instance (value) (setq KeyValueFactory.jcell_instance value))
(gv-define-simple-setter KeyValueFactory.jstatic_instance KeyValueFactory.jset_instance)

(defun KeyValueFactory.jnew_0 ()
  (let ((this (make-instance 'KeyValueFactory)))
    (KeyValueFactory.jinit_0 this)
    this))

(defun KeyValueFactory.jinit_0 (this)
    (setf (slot-value this 'f_MAP) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  this)

    
(defun KeyValueFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (KeyValueFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this KeyValueFactory) l_key)
  (let ()
    (cl-block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_MAP) l_key))
            (progn
            (cl-return-from jreturn l_key)))
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_MAP) l_key)))))


(JR.classPackage "KeyValueFactory" "org.allbinary.resources")

