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

(defclass UserEmailConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_userEmailEventsConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote UserEmailConfiguration) (quote (UserEmailConfigurationInterface )))

    
(defun UserEmailConfiguration.jnew_0 ()
  (let ((this (make-instance 'UserEmailConfiguration)))
    (UserEmailConfiguration.jinit_0 this)
    this))

(defun UserEmailConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (jm_setUserEmailEventsConfigurationInterface_1 this (UserEmailEventsConfiguration.jnew_0))))
  this)

    
(defun UserEmailConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'UserEmailConfiguration)))
    (UserEmailConfiguration.jinit_1 this l_hashMap)
    this))

(defun UserEmailConfiguration.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (jm_setUserEmailEventsConfigurationInterface_1 this (UserEmailEventsConfiguration.jnew_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_getUserEmailEventsConfigurationInterface_0) (cl-defgeneric jm_getUserEmailEventsConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserEmailEventsConfigurationInterface_0 ((this UserEmailConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userEmailEventsConfigurationInterface)))))

    
(unless (fboundp 'jm_setUserEmailEventsConfigurationInterface_1) (cl-defgeneric jm_setUserEmailEventsConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserEmailEventsConfigurationInterface_1 ((this UserEmailConfiguration) l_userEmailEventsConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailEventsConfigurationInterface) l_userEmailEventsConfigurationInterface))))
(JR.inheritStatics "UserEmailConfiguration" "UserEmailConfigurationInterface")


(JR.classPackage "UserEmailConfiguration" "org.allbinary.logic.communication.smtp.configuration.user")

