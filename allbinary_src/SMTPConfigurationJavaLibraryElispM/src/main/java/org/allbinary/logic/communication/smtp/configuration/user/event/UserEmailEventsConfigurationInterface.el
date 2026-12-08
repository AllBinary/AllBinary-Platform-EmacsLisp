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

(defclass UserEmailEventsConfigurationInterface (JObject)
  ())

(defun UserEmailEventsConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventsConfigurationInterface)))
    (UserEmailEventsConfigurationInterface.jinit_0 this)
    this))

(defun UserEmailEventsConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getEventConfigurationHashMap_0) (cl-defgeneric jm_getEventConfigurationHashMap_0 (this)))
(cl-defmethod jm_getEventConfigurationHashMap_0 ((this UserEmailEventsConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEventConfigurationHashMap")))

    
(unless (fboundp 'jm_addUserEmailEventConfiguration_1) (cl-defgeneric jm_addUserEmailEventConfiguration_1 (this p1)))
(cl-defmethod jm_addUserEmailEventConfiguration_1 ((this UserEmailEventsConfigurationInterface) l_userEmailEventConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addUserEmailEventConfiguration")))

    
(unless (fboundp 'jm_getEventListener_3) (cl-defgeneric jm_getEventListener_3 (this p1 p2 p3)))
(cl-defmethod jm_getEventListener_3 ((this UserEmailEventsConfigurationInterface) l_abeClientInformation l_userEmailEventNameData l_userInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getEventListener")))


(JR.classPackage "UserEmailEventsConfigurationInterface" "org.allbinary.logic.communication.smtp.configuration.user.event")

