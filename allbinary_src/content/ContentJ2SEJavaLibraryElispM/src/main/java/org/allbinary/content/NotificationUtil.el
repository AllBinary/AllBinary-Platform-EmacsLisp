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
  ((f_notificationManager :initform nil)))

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
    (setf (slot-value this 'f_notificationManager) (jm_getSystemService_1 (jm_getContext_0 (ResourceUtil.jm_getInstance_0)) (Context.jstatic_NOTIFICATION_SERVICE)))
  this)

    
(defun NotificationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NotificationUtil.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_notify_3) (cl-defgeneric jm_notify_3 (this p1 p2 p3)))
(cl-defmethod jm_notify_3 ((this NotificationUtil) l_command l_resource l_message)
  (let (l_context l_intent l_integer l_notification l_pendingIntent)
    (cl-block jreturn
        (setf l_context (jm_getContext_0 (ResourceUtil.jm_getInstance_0)))
        (setf l_intent (jm_getIntent_1 (CommandUriAction.jm_getInstance_0) l_command))
        (setf l_integer (jm_getResourceId_1 (ResourceUtil.jm_getInstance_0) l_resource))
        (setf l_notification (Notification.jnew_3 (jm_intValue_0 l_integer) l_message (JR.currentTimeMillis)))
        (setf l_pendingIntent (PendingIntent.jm_getActivity_4 l_context 0 l_intent 0))
        (jm_setLatestEventInfo_4 l_notification l_context (jm_getLabel_0 l_command) l_message l_pendingIntent)
        (jm_notify_2 (JR.lexicalField this 'f_notificationManager) (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_command) l_notification))))


(JR.classPackage "NotificationUtil" "org.allbinary.content")

