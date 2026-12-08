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

(defclass NotificationBuilder (JObject)
  ())

(defvar NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER :jnone)
(defun NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER ()
  (when (eq NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER :jnone) (setq NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER nil) (setq NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER (NotificationBuilder.jnew_0)))
  NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER)
(defun NotificationBuilder.jset_NULL_NOTIFICATION_BUILDER (value) (setq NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER value))
(gv-define-simple-setter NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER NotificationBuilder.jset_NULL_NOTIFICATION_BUILDER)

(defun NotificationBuilder.jnew_0 ()
  (let ((this (make-instance 'NotificationBuilder)))
    (NotificationBuilder.jinit_0 this)
    this))

(defun NotificationBuilder.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_build_5) (cl-defgeneric jm_build_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_build_5 ((this NotificationBuilder) l_context l_command l_message l_integer l_pendingIntent)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullParcelable.jstatic_NULL_PARCELABLE)))))


(JR.classPackage "NotificationBuilder" "org.allbinary.content")

