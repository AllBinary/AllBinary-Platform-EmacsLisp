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
  ((f_logUtil :initform nil)
   (f_notificationManager :initform nil)
   (f_notificationBuilder :initform nil)))

(defvar NotificationUtil.jcell_SINGLETON :jnone)
(defun NotificationUtil.jstatic_SINGLETON ()
  (when (eq NotificationUtil.jcell_SINGLETON :jnone) (setq NotificationUtil.jcell_SINGLETON nil) (setq NotificationUtil.jcell_SINGLETON (NotificationUtil.jnew_0)))
  NotificationUtil.jcell_SINGLETON)
(defun NotificationUtil.jset_SINGLETON (value) (setq NotificationUtil.jcell_SINGLETON value))
(gv-define-simple-setter NotificationUtil.jstatic_SINGLETON NotificationUtil.jset_SINGLETON)

    
(defun NotificationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NotificationUtil.jstatic_SINGLETON)))))

    
(defun NotificationUtil.jnew_0 ()
  (let ((this (make-instance 'NotificationUtil)))
    (NotificationUtil.jinit_0 this)
    this))

(defun NotificationUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_notificationManager) (jm_getSystemService_1 (jm_getContext_0 (ResourceUtil.jm_getInstance_0)) (Context.jstatic_NOTIFICATION_SERVICE)))
    
  (let (l_SDK_VERSION)
    (cl-block jreturn
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (if (> l_SDK_VERSION 22)
            (progn
            (setf (JR.lexicalField this 'f_notificationBuilder) (NotificationBuilderAPI23.jnew_0)))
            (progn
            (setf (JR.lexicalField this 'f_notificationBuilder) (NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER))))))
  this)

    
(unless (fboundp 'jm_notify_3) (cl-defgeneric jm_notify_3 (this p1 p2 p3)))
(cl-defmethod jm_notify_3 ((this NotificationUtil) l_command l_resource l_message)
  (let (l_context l_intent l_integer l_FLAG_IMMUTABLE l_SDK_VERSION l_pendingIntent l_commonStrings)
    (cl-block jreturn
        (setf l_context (jm_getContext_0 (ResourceUtil.jm_getInstance_0)))
        (setf l_intent (jm_getIntent_1 (CommandUriAction.jm_getInstance_0) l_command))
        (setf l_integer (jm_getResourceId_1 (ResourceUtil.jm_getInstance_0) l_resource))
        (setf l_FLAG_IMMUTABLE (JR.i32 (ash 1 (logand 26 31))))
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (setf l_pendingIntent (PendingIntent.jm_getActivity_4 l_context 0 l_intent (if (> l_SDK_VERSION 22) l_FLAG_IMMUTABLE 0)))
        (if (null (JR.lexicalField this 'f_notificationBuilder))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_NOT_IMPLEMENTED))
            (cl-return-from jreturn)))
        (jm_build_5 (JR.lexicalField this 'f_notificationBuilder) l_context l_command l_message l_integer l_pendingIntent))))


(JR.classPackage "NotificationUtil" "org.allbinary.content")

