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
;;;; package org.allbinary.logic.communication.smtp.configuration.user

(defclass UserEmailConfigurationInterface (JObject)
  ())

(defun UserEmailConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'UserEmailConfigurationInterface)))
    (UserEmailConfigurationInterface.jinit_0 this)
    this))

(defun UserEmailConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getUserEmailEventsConfigurationInterface_0) (cl-defgeneric jm_getUserEmailEventsConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserEmailEventsConfigurationInterface_0 ((this UserEmailConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserEmailEventsConfigurationInterface")))

    
(unless (fboundp 'jm_setUserEmailEventsConfigurationInterface_1) (cl-defgeneric jm_setUserEmailEventsConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserEmailEventsConfigurationInterface_1 ((this UserEmailConfigurationInterface) l_emailEventsConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setUserEmailEventsConfigurationInterface")))


(JR.classPackage "UserEmailConfigurationInterface" "org.allbinary.logic.communication.smtp.configuration.user")

