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

(defclass NotificationUtil (JObject)
  ())

(defvar NotificationUtil.jcell_SINGLETON :jnone)
(defun NotificationUtil.jstatic_SINGLETON ()
  (when (eq NotificationUtil.jcell_SINGLETON :jnone) (setq NotificationUtil.jcell_SINGLETON nil) (setq NotificationUtil.jcell_SINGLETON (NotificationUtil.jnew_0)))
  NotificationUtil.jcell_SINGLETON)
(defun NotificationUtil.jset_SINGLETON (value) (setq NotificationUtil.jcell_SINGLETON value))
(gv-define-simple-setter NotificationUtil.jstatic_SINGLETON NotificationUtil.jset_SINGLETON)

(defun NotificationUtil.jnew_0 ()
  (let ((this (make-instance 'NotificationUtil)))
    (NotificationUtil.jinit_0 this)
    this))

(defun NotificationUtil.jinit_0 (this)
  this)

    
(defun NotificationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NotificationUtil.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_notify_3) (cl-defgeneric jm_notify_3 (this p1 p2 p3)))
(cl-defmethod jm_notify_3 ((this NotificationUtil) l_command l_resource l_message)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "NotificationUtil" "org.allbinary.content")

