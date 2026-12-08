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

(defclass UserEmailEventListenerFactory (JObject)
  ())

    
(defun UserEmailEventListenerFactory.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventListenerFactory)))
    (UserEmailEventListenerFactory.jinit_0 this)
    this))

(defun UserEmailEventListenerFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun UserEmailEventListenerFactory.jm_getInstance_3 (l_abeClientInformation l_userEmailEventConfigurationInterface l_userInterface)
  (let (l_params l_classes)
    (cl-block jreturn
        (setf l_params (JR.newArray nil 1))
        (setf l_classes (JR.newArray nil 1))
        (setf (aref l_classes 0) "UserInterface")
        (setf (aref l_params 0) l_userInterface)
        (cl-return-from jreturn (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation (jm_getEventListenerClassPath_0 l_userEmailEventConfigurationInterface) l_classes l_params)))))


(JR.classPackage "UserEmailEventListenerFactory" "org.allbinary.logic.communication.smtp.configuration.user.event")

