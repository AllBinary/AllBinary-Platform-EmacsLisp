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
;;;; package org.allbinary.globals

(defclass MESSAGES (JObject)
  ())

(defvar MESSAGES.jcell_CONTACTADMIN :jnone)
(defun MESSAGES.jstatic_CONTACTADMIN ()
  (when (eq MESSAGES.jcell_CONTACTADMIN :jnone) (setq MESSAGES.jcell_CONTACTADMIN nil) (setq MESSAGES.jcell_CONTACTADMIN "Please contact the administrator."))
  MESSAGES.jcell_CONTACTADMIN)
(defun MESSAGES.jset_CONTACTADMIN (value) (setq MESSAGES.jcell_CONTACTADMIN value))
(gv-define-simple-setter MESSAGES.jstatic_CONTACTADMIN MESSAGES.jset_CONTACTADMIN)

    
(defun MESSAGES.jnew_0 ()
  (let ((this (make-instance 'MESSAGES)))
    (MESSAGES.jinit_0 this)
    this))

(defun MESSAGES.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "MESSAGES" "org.allbinary.globals")

