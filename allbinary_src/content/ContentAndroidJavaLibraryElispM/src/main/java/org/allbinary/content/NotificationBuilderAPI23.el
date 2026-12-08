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

(defclass NotificationBuilderAPI23 (NotificationBuilder)
  ())

(defun NotificationBuilderAPI23.jnew_0 ()
  (let ((this (make-instance 'NotificationBuilderAPI23)))
    (NotificationBuilderAPI23.jinit_0 this)
    this))

(defun NotificationBuilderAPI23.jinit_0 (this)
  (JR.superInit "NotificationBuilder" 0 this)
  this)

    
(unless (fboundp 'jm_build_5) (cl-defgeneric jm_build_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_build_5 ((this NotificationBuilderAPI23) l_context l_command l_message l_integer l_pendingIntent)
  (if (or (and l_command (with-no-warnings (cl-next-method-p)) (cl-find-class 'Command) (not (JR.instanceOf l_command 'Command))) (and l_integer (with-no-warnings (cl-next-method-p)) (cl-find-class 'Integer) (not (JR.instanceOf l_integer 'Integer)))) (cl-call-next-method)
  (let (l_notification)
    (cl-block jreturn
        (setf l_notification (jm_build_0 (jm_setContentIntent_1 (jm_setContentText_1 (jm_setContentTitle_1 (jm_setWhen_1 (jm_setTicker_1 (jm_setSmallIcon_1 (Builder.jnew_1 l_context) (jm_intValue_0 l_integer)) l_message) (JR.currentTimeMillis)) (jm_getLabel_0 l_command)) l_message) l_pendingIntent)))
        (cl-return-from jreturn l_notification)))))
(JR.inheritStatics "NotificationBuilderAPI23" "NotificationBuilder")


(JR.classPackage "NotificationBuilderAPI23" "org.allbinary.content")

