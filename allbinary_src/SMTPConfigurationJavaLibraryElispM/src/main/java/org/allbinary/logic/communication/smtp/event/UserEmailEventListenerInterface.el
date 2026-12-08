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
;;;; package org.allbinary.logic.communication.smtp.event

(defclass UserEmailEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote UserEmailEventListenerInterface) (quote (EventListener )))

(defun UserEmailEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventListenerInterface)))
    (UserEmailEventListenerInterface.jinit_0 this)
    this))

(defun UserEmailEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEmailSendRequest_1) (cl-defgeneric jm_onEmailSendRequest_1 (this p1)))
(cl-defmethod jm_onEmailSendRequest_1 ((this UserEmailEventListenerInterface) l_userEmailInfoEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onEmailSendRequest")))
(JR.inheritStatics "UserEmailEventListenerInterface" "EventListener")


(JR.classPackage "UserEmailEventListenerInterface" "org.allbinary.logic.communication.smtp.event")

