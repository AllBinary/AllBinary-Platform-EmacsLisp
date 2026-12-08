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
;;;; package org.allbinary.logic.communication.smtp.event.modules.event.user

(defclass UserEmailEventListenerModule (JObject)
  ((f_logUtil :initform nil)
   (f_userInterface :initform nil)))

(JR.registerInterfaces (quote UserEmailEventListenerModule) (quote (UserEmailEventListenerInterface )))

    
(defun UserEmailEventListenerModule.jnew_1 (l_userInterface)
  (let ((this (make-instance 'UserEmailEventListenerModule)))
    (UserEmailEventListenerModule.jinit_1 this l_userInterface)
    this))

(defun UserEmailEventListenerModule.jinit_1 (this l_userInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userInterface) l_userInterface)))
  this)

    
(unless (fboundp 'jm_onEmailSendFailure_1) (cl-defgeneric jm_onEmailSendFailure_1 (this p1)))
(cl-defmethod jm_onEmailSendFailure_1 ((this UserEmailEventListenerModule) l_emailEvent)
  (let (l_to l_email)
    (cl-block jreturn
        (setf l_to (jm_getSecondaryEmail_0 (JR.lexicalField this 'f_userInterface)))
        (setf l_email (BasicEmail.jnew_2 (jm_getEmailInfo_0 l_emailEvent) l_to))
        (jm_offer_1 (EmailQueueFactory.jm_getInstance_0) (jm_getEmail_0 l_email)))))

    
(unless (fboundp 'jm_onEmailSendRequest_1) (cl-defgeneric jm_onEmailSendRequest_1 (this p1)))
(cl-defmethod jm_onEmailSendRequest_1 ((this UserEmailEventListenerModule) l_emailEvent)
  (let (l_to l_email)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Add Email To Que For Sending: " (jm_toString_0 l_emailEvent)) this "onEmailSendRequest")))
        (setf l_to (jm_getMainEmail_0 (JR.lexicalField this 'f_userInterface)))
        (setf l_email (BasicEmail.jnew_2 (jm_getEmailInfo_0 l_emailEvent) l_to))
        (jm_offer_1 (EmailQueueFactory.jm_getInstance_0) (jm_getEmail_0 l_email)))))
(JR.inheritStatics "UserEmailEventListenerModule" "UserEmailEventListenerInterface")


(JR.classPackage "UserEmailEventListenerModule" "org.allbinary.logic.communication.smtp.event.modules.event.user")

