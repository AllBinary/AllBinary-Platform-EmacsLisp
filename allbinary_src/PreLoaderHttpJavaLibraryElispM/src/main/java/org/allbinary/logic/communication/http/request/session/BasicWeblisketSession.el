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
;;;; package org.allbinary.logic.communication.http.request.session

(defclass BasicWeblisketSession (JObject)
  ((f_session :initform nil)
   (f_pageContext :initform nil)))

    
(defun BasicWeblisketSession.jnew_1 (l_pageContext)
  (let ((this (make-instance 'BasicWeblisketSession)))
    (BasicWeblisketSession.jinit_1 this l_pageContext)
    this))

(defun BasicWeblisketSession.jinit_1 (this l_pageContext)
    
    
  (let (l_request)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf l_request (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_session) (jm_getSession_1 l_request t))))
  this)

    
(unless (fboundp 'jm_setRole_1) (cl-defgeneric jm_setRole_1 (this p1)))
(cl-defmethod jm_setRole_1 ((this BasicWeblisketSession) l_aRole)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (JR.toString (BasicUserRoleData.jstatic_NAME)) l_aRole))))

    
(unless (fboundp 'jm_getRole_0) (cl-defgeneric jm_getRole_0 (this)))
(cl-defmethod jm_getRole_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (JR.toString (BasicUserRoleData.jstatic_NAME)))))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this BasicWeblisketSession) l_password)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (UserData.jstatic_PASSWORD) l_password))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this BasicWeblisketSession) l_userName)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (UserData.jstatic_USERNAME) l_userName))))

    
(unless (fboundp 'jm_setPaymentMethod_1) (cl-defgeneric jm_setPaymentMethod_1 (this p1)))
(cl-defmethod jm_setPaymentMethod_1 ((this BasicWeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (JR.toString (PaymentGatewayData.jstatic_NAME)) l_value))))

    
(unless (fboundp 'jm_setAuthenticated_0) (cl-defgeneric jm_setAuthenticated_0 (this)))
(cl-defmethod jm_setAuthenticated_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE_STRING)))))

    
(unless (fboundp 'jm_setAttempts_1) (cl-defgeneric jm_setAttempts_1 (this p1)))
(cl-defmethod jm_setAttempts_1 ((this BasicWeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_ATTEMPTS) l_value))))

    
(unless (fboundp 'jm_setTimeout_1) (cl-defgeneric jm_setTimeout_1 (this p1)))
(cl-defmethod jm_setTimeout_1 ((this BasicWeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_TIMEOUT) l_value))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this BasicWeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_value))))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (GLOBALS2.jstatic_WEBAPPPATH))))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (UserData.jstatic_USERNAME))))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (UserData.jstatic_PASSWORD))))))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (JR.toString (PaymentGatewayData.jstatic_NAME)))))))

    
(unless (fboundp 'jm_getAuthentication_0) (cl-defgeneric jm_getAuthentication_0 (this)))
(cl-defmethod jm_getAuthentication_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED))))))

    
(unless (fboundp 'jm_getAttempts_0) (cl-defgeneric jm_getAttempts_0 (this)))
(cl-defmethod jm_getAttempts_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_ATTEMPTS))))))

    
(unless (fboundp 'jm_getTimeout_0) (cl-defgeneric jm_getTimeout_0 (this)))
(cl-defmethod jm_getTimeout_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_TIMEOUT))))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))))))

    
(unless (fboundp 'jm_setAuthenticated_1) (cl-defgeneric jm_setAuthenticated_1 (this p1)))
(cl-defmethod jm_setAuthenticated_1 ((this BasicWeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE_STRING)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_TIMEOUT))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (JR.toString (BasicUserRoleData.jstatic_NAME)))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (UserData.jstatic_USERNAME)))))

    
(unless (fboundp 'jm_getCreationTime_0) (cl-defgeneric jm_getCreationTime_0 (this)))
(cl-defmethod jm_getCreationTime_0 ((this BasicWeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCreationTime_0 (JR.lexicalField this 'f_session))))))

    
(unless (fboundp 'jm_getLastAccessedTime_0) (cl-defgeneric jm_getLastAccessedTime_0 (this)))
(cl-defmethod jm_getLastAccessedTime_0 ((this BasicWeblisketSession))
  (let (l_lastAccessedTime)
    (cl-block jreturn
        (setf l_lastAccessedTime (jm_getLastAccessedTime_0 (JR.lexicalField this 'f_session)))
        (cl-return-from jreturn l_lastAccessedTime))))


(JR.classPackage "BasicWeblisketSession" "org.allbinary.logic.communication.http.request.session")

