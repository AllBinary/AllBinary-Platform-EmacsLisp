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

(defclass ServletStrings (JObject)
  ((f_DOPOST :initform nil)
   (f_DOGET :initform nil)
   (f_REQUEST_EXCEPTION :initform nil)))

(defvar ServletStrings.jcell_instance :jnone)
(defun ServletStrings.jstatic_instance ()
  (when (eq ServletStrings.jcell_instance :jnone) (setq ServletStrings.jcell_instance nil) (setq ServletStrings.jcell_instance (ServletStrings.jnew_0)))
  ServletStrings.jcell_instance)
(defun ServletStrings.jset_instance (value) (setq ServletStrings.jcell_instance value))
(gv-define-simple-setter ServletStrings.jstatic_instance ServletStrings.jset_instance)

(defun ServletStrings.jnew_0 ()
  (let ((this (make-instance 'ServletStrings)))
    (ServletStrings.jinit_0 this)
    this))

(defun ServletStrings.jinit_0 (this)
    (setf (slot-value this 'f_DOPOST) "doPost")
    (setf (slot-value this 'f_DOGET) "doGet")
    (setf (slot-value this 'f_REQUEST_EXCEPTION) "Request Failed")
  this)

    
(defun ServletStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ServletStrings.jstatic_instance)))))


(JR.classPackage "ServletStrings" "org.allbinary.logic.string")

