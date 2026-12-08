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
;;;; package org.allbinary.logic.communication.smtp.configuration.user.event

(defclass UserEmailEventConfigurationInterface (JObject)
  ())

(defun UserEmailEventConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventConfigurationInterface)))
    (UserEmailEventConfigurationInterface.jinit_0 this)
    this))

(defun UserEmailEventConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this UserEmailEventConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this UserEmailEventConfigurationInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_getEventListenerClassPath_0) (cl-defgeneric jm_getEventListenerClassPath_0 (this)))
(cl-defmethod jm_getEventListenerClassPath_0 ((this UserEmailEventConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEventListenerClassPath")))

    
(unless (fboundp 'jm_setEventListenerClassPath_1) (cl-defgeneric jm_setEventListenerClassPath_1 (this p1)))
(cl-defmethod jm_setEventListenerClassPath_1 ((this UserEmailEventConfigurationInterface) l_eventListenerClassPath)
  (JR.throw (JR.newException "AbstractMethodError" "setEventListenerClassPath")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this UserEmailEventConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))


(JR.classPackage "UserEmailEventConfigurationInterface" "org.allbinary.logic.communication.smtp.configuration.user.event")

