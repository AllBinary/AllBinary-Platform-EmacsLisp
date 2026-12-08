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
;;;; package org.allbinary.logic.communication.smtp.event.modules.log

(defclass LogUserEmailEventListenerModule (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote LogUserEmailEventListenerModule) (quote (UserEmailEventListenerInterface )))

    
(defun LogUserEmailEventListenerModule.jnew_0 ()
  (let ((this (make-instance 'LogUserEmailEventListenerModule)))
    (LogUserEmailEventListenerModule.jinit_0 this)
    this))

(defun LogUserEmailEventListenerModule.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_onEmailSendRequest_1) (cl-defgeneric jm_onEmailSendRequest_1 (this p1)))
(cl-defmethod jm_onEmailSendRequest_1 ((this LogUserEmailEventListenerModule) l_userEmailInfoEvent)
  (let (l_message)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_message (JR.concat (JR.unescape "Logging EmailEvent - Temporary Listener for debugging.\\n\\n") (jm_toString_0 l_userEmailInfoEvent)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_message this "onEmailSendRequest"))))))
(JR.inheritStatics "LogUserEmailEventListenerModule" "UserEmailEventListenerInterface")


(JR.classPackage "LogUserEmailEventListenerModule" "org.allbinary.logic.communication.smtp.event.modules.log")

