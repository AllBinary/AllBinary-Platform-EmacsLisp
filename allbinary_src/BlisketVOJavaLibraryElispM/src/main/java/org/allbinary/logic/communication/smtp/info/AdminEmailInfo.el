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
;;;; package org.allbinary.logic.communication.smtp.info

(defclass AdminEmailInfo (BasicEmailInfo)
  ((f_logUtil :initform nil)))

    
(defun AdminEmailInfo.jnew_2 (l_subject l_textBody)
  (let ((this (make-instance 'AdminEmailInfo)))
    (AdminEmailInfo.jinit_2 this l_subject l_textBody)
    this))

(defun AdminEmailInfo.jinit_2 (this l_subject l_textBody)
  (let (l_commonStrings)
    (cl-block jreturn
        (progn (JR.superInit "BasicEmailInfo" 2 this l_subject l_textBody)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AdminEmailInfo))
  (let (l_adminConfigurationInterface l_contextConfigurationInterface l_emailServerConfigurationInterface)
    (cl-block jreturn
        (setf l_adminConfigurationInterface (AdminConfiguration.jnew_0))
        (setf l_contextConfigurationInterface (jm_getContextConfigurationInterface_0 l_adminConfigurationInterface))
        (setf l_emailServerConfigurationInterface (jm_getEmailServerConfigurationInterface_0 l_contextConfigurationInterface))
        (jm_setEmailServerConfigurationInterface_1 this l_emailServerConfigurationInterface))))
(JR.inheritStatics "AdminEmailInfo" "BasicEmailInfo")


(JR.classPackage "AdminEmailInfo" "org.allbinary.logic.communication.smtp.info")

