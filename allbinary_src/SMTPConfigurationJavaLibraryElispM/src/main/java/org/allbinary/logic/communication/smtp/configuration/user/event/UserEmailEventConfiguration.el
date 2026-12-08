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

(defclass UserEmailEventConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_eventListenerClassPath :initform nil)))

(JR.registerInterfaces (quote UserEmailEventConfiguration) (quote (UserEmailEventConfigurationInterface )))

    
(defun UserEmailEventConfiguration.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventConfiguration)))
    (UserEmailEventConfiguration.jinit_0 this)
    this))

(defun UserEmailEventConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (jm_setEventListenerClassPath_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New" this " Constructor")))))
  this)

    
(defun UserEmailEventConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'UserEmailEventConfiguration)))
    (UserEmailEventConfiguration.jinit_1 this l_hashMap)
    this))

(defun UserEmailEventConfiguration.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this (jm_get_1 l_hashMap (UserEmailEventConfigurationData.jstatic_NAME)))
        (jm_setEventListenerClassPath_1 this (jm_get_1 l_hashMap (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Log: " (JR.str (jm_log_0 this))) this " Constructor")))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this UserEmailEventConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this UserEmailEventConfiguration) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getEventListenerClassPath_0) (cl-defgeneric jm_getEventListenerClassPath_0 (this)))
(cl-defmethod jm_getEventListenerClassPath_0 ((this UserEmailEventConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_eventListenerClassPath)))))

    
(unless (fboundp 'jm_setEventListenerClassPath_1) (cl-defgeneric jm_setEventListenerClassPath_1 (this p1)))
(cl-defmethod jm_setEventListenerClassPath_1 ((this UserEmailEventConfiguration) l_eventListenerClassPath)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerClassPath) l_eventListenerClassPath))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this UserEmailEventConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "\\nUser Email Event Log Info:") (JR.unescape "\\nName: ")) (jm_getName_0 this)) (JR.unescape "\\nEventListenerClassPath: ")) (JR.str (jm_getEventListenerClassPath_0 this)))))))
(JR.inheritStatics "UserEmailEventConfiguration" "UserEmailEventConfigurationInterface")


(JR.classPackage "UserEmailEventConfiguration" "org.allbinary.logic.communication.smtp.configuration.user.event")

