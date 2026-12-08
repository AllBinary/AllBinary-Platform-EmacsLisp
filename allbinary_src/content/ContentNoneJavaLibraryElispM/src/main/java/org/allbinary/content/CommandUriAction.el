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
;;;; package org.allbinary.content

(defclass CommandUriAction (JObject)
  ((f_logUtil :initform nil)))

(defvar CommandUriAction.jcell_instance :jnone)
(defun CommandUriAction.jstatic_instance ()
  (when (eq CommandUriAction.jcell_instance :jnone) (setq CommandUriAction.jcell_instance nil) (setq CommandUriAction.jcell_instance (CommandUriAction.jnew_0)))
  CommandUriAction.jcell_instance)
(defun CommandUriAction.jset_instance (value) (setq CommandUriAction.jcell_instance value))
(gv-define-simple-setter CommandUriAction.jstatic_instance CommandUriAction.jset_instance)

(defun CommandUriAction.jnew_0 ()
  (let ((this (make-instance 'CommandUriAction)))
    (CommandUriAction.jinit_0 this)
    this))

(defun CommandUriAction.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun CommandUriAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CommandUriAction.jstatic_instance)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this CommandUriAction) l_command l_url)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this CommandUriAction) l_command)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "CommandUriAction" "org.allbinary.content")

