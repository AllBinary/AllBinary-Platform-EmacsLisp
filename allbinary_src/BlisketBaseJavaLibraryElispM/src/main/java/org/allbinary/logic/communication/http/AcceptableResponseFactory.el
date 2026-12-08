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
;;;; package org.allbinary.logic.communication.http

(defclass AcceptableResponseFactory (JObject)
  ((f_HTML :initform nil)
   (f_WML :initform nil)
   (f_VXML :initform nil)))

(defvar AcceptableResponseFactory.jcell_instance :jnone)
(defun AcceptableResponseFactory.jstatic_instance ()
  (when (eq AcceptableResponseFactory.jcell_instance :jnone) (setq AcceptableResponseFactory.jcell_instance nil) (setq AcceptableResponseFactory.jcell_instance (AcceptableResponseFactory.jnew_0)))
  AcceptableResponseFactory.jcell_instance)
(defun AcceptableResponseFactory.jset_instance (value) (setq AcceptableResponseFactory.jcell_instance value))
(gv-define-simple-setter AcceptableResponseFactory.jstatic_instance AcceptableResponseFactory.jset_instance)

(defun AcceptableResponseFactory.jnew_0 ()
  (let ((this (make-instance 'AcceptableResponseFactory)))
    (AcceptableResponseFactory.jinit_0 this)
    this))

(defun AcceptableResponseFactory.jinit_0 (this)
    (setf (slot-value this 'f_HTML) (AcceptableResponse.jnew_3 "text/html" "html" 0))
    (setf (slot-value this 'f_WML) (AcceptableResponse.jnew_3 "text/wml" "wml" 1))
    (setf (slot-value this 'f_VXML) (AcceptableResponse.jnew_3 "text/vxml" "vxml" 2))
  this)

    
(defun AcceptableResponseFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AcceptableResponseFactory.jstatic_instance)))))


(JR.classPackage "AcceptableResponseFactory" "org.allbinary.logic.communication.http")

