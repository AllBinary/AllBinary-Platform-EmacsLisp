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
;;;; package org.allbinary.midlet

(defclass MidletStrings (JObject)
  ((f_COMMAND_ACTION :initform nil)))

(defvar MidletStrings.jcell_instance :jnone)
(defun MidletStrings.jstatic_instance ()
  (when (eq MidletStrings.jcell_instance :jnone) (setq MidletStrings.jcell_instance nil) (setq MidletStrings.jcell_instance (MidletStrings.jnew_0)))
  MidletStrings.jcell_instance)
(defun MidletStrings.jset_instance (value) (setq MidletStrings.jcell_instance value))
(gv-define-simple-setter MidletStrings.jstatic_instance MidletStrings.jset_instance)

(defun MidletStrings.jnew_0 ()
  (let ((this (make-instance 'MidletStrings)))
    (MidletStrings.jinit_0 this)
    this))

(defun MidletStrings.jinit_0 (this)
    (setf (slot-value this 'f_COMMAND_ACTION) "commandAction")
  this)

    
(defun MidletStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MidletStrings.jstatic_instance)))))


(JR.classPackage "MidletStrings" "org.allbinary.midlet")

