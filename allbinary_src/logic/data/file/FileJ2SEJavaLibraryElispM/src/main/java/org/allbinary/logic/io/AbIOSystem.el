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
;;;; package org.allbinary.logic.io

(defclass AbIOSystem (JObject)
  ((f_type :initform nil)))

(defvar AbIOSystem.jcell_instance :jnone)
(defun AbIOSystem.jstatic_instance ()
  (when (eq AbIOSystem.jcell_instance :jnone) (setq AbIOSystem.jcell_instance nil) (setq AbIOSystem.jcell_instance (AbIOSystem.jnew_0)))
  AbIOSystem.jcell_instance)
(defun AbIOSystem.jset_instance (value) (setq AbIOSystem.jcell_instance value))
(gv-define-simple-setter AbIOSystem.jstatic_instance AbIOSystem.jset_instance)

(defun AbIOSystem.jnew_0 ()
  (let ((this (make-instance 'AbIOSystem)))
    (AbIOSystem.jinit_0 this)
    this))

(defun AbIOSystem.jinit_0 (this)
    (setf (slot-value this 'f_type) "java.io")
  this)

    
(defun AbIOSystem.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbIOSystem.jstatic_instance)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this AbIOSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_isType_1) (cl-defgeneric jm_isType_1 (this p1)))
(cl-defmethod jm_isType_1 ((this AbIOSystem) l_type)
  (let ()
    (cl-block jreturn
        (if (= (JR.compareTo (JR.lexicalField this 'f_type) l_type) 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))


(JR.classPackage "AbIOSystem" "org.allbinary.logic.io")

