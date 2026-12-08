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
;;;; package org.allbinary.business.context.configuration

(defclass ContextConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_emailServerConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote ContextConfiguration) (quote (ContextConfigurationInterface )))

    
(defun ContextConfiguration.jnew_0 ()
  (let ((this (make-instance 'ContextConfiguration)))
    (ContextConfiguration.jinit_0 this)
    this))

(defun ContextConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "ContextConfiguration")
        (jm_setEmailServerConfigurationInterface_1 this (EmailServerConfiguration.jnew_0))))
  this)

    
(defun ContextConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'ContextConfiguration)))
    (ContextConfiguration.jinit_1 this l_hashMap)
    this))

(defun ContextConfiguration.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "ContextConfiguration(HashMap)")
        (jm_setEmailServerConfigurationInterface_1 this (EmailServerConfiguration.jnew_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_getEmailServerConfigurationInterface_0) (cl-defgeneric jm_getEmailServerConfigurationInterface_0 (this)))
(cl-defmethod jm_getEmailServerConfigurationInterface_0 ((this ContextConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_emailServerConfigurationInterface)))))

    
(unless (fboundp 'jm_setEmailServerConfigurationInterface_1) (cl-defgeneric jm_setEmailServerConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setEmailServerConfigurationInterface_1 ((this ContextConfiguration) l_emailServerConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailServerConfigurationInterface) l_emailServerConfigurationInterface))))
(JR.inheritStatics "ContextConfiguration" "ContextConfigurationInterface")


(JR.classPackage "ContextConfiguration" "org.allbinary.business.context.configuration")

