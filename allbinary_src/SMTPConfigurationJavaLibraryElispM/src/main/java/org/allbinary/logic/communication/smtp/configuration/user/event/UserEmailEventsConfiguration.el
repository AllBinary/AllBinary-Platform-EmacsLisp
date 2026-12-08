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

(defclass UserEmailEventsConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_emailEventHashMap :initform nil)))

(JR.registerInterfaces (quote UserEmailEventsConfiguration) (quote (UserEmailEventsConfigurationInterface )))

    
(defun UserEmailEventsConfiguration.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventsConfiguration)))
    (UserEmailEventsConfiguration.jinit_0 this)
    this))

(defun UserEmailEventsConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_init_0 this)))
  this)

    
(defun UserEmailEventsConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'UserEmailEventsConfiguration)))
    (UserEmailEventsConfiguration.jinit_1 this l_hashMap)
    this))

(defun UserEmailEventsConfiguration.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this UserEmailEventsConfiguration))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailEventHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this " Constructor"))))))

    
(unless (fboundp 'jm_getEventConfigurationHashMap_0) (cl-defgeneric jm_getEventConfigurationHashMap_0 (this)))
(cl-defmethod jm_getEventConfigurationHashMap_0 ((this UserEmailEventsConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_emailEventHashMap)))))

    
(unless (fboundp 'jm_addUserEmailEventConfiguration_1) (cl-defgeneric jm_addUserEmailEventConfiguration_1 (this p1)))
(cl-defmethod jm_addUserEmailEventConfiguration_1 ((this UserEmailEventsConfiguration) l_userEmailEventConfigurationInterface)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Adding: " (jm_log_0 l_userEmailEventConfigurationInterface)) this "addUserEmailEventConfiguration")))
        (jm_put_2 (JR.lexicalField this 'f_emailEventHashMap) (jm_getName_0 l_userEmailEventConfigurationInterface) l_userEmailEventConfigurationInterface))))

    
(unless (fboundp 'jm_getEventListener_3) (cl-defgeneric jm_getEventListener_3 (this p1 p2 p3)))
(cl-defmethod jm_getEventListener_3 ((this UserEmailEventsConfiguration) l_abeClientInformation l_userEmailEventNameData l_userInterface)
  (let (l_userEmailEventConfigurationInterface)
    (cl-block jreturn
        (setf l_userEmailEventConfigurationInterface (jm_get_1 (JR.lexicalField this 'f_emailEventHashMap) (jm_toString_0 l_userEmailEventNameData)))
        (cl-return-from jreturn (UserEmailEventListenerFactory.jm_getInstance_3 l_abeClientInformation l_userEmailEventConfigurationInterface l_userInterface)))))
(JR.inheritStatics "UserEmailEventsConfiguration" "UserEmailEventsConfigurationInterface")


(JR.classPackage "UserEmailEventsConfiguration" "org.allbinary.logic.communication.smtp.configuration.user.event")

