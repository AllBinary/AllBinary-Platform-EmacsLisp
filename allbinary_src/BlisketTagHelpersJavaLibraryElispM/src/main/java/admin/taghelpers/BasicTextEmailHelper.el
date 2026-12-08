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
;;;; package admin.taghelpers

(defclass BasicTextEmailHelper (TagHelper)
  ((f_abeClientInformation :initform nil)
   (f_hashMap :initform nil)
   (f_pageContext :initform nil)))

    
(defun BasicTextEmailHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'BasicTextEmailHelper)))
    (BasicTextEmailHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun BasicTextEmailHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap)))
  this)

    
(unless (fboundp 'jm_send_0) (cl-defgeneric jm_send_0 (this)))
(cl-defmethod jm_send_0 ((this BasicTextEmailHelper))
  (let (l_adminEmailSubject l_adminEmailTextBody l_adminBasicEmailInfo l_adminEmailInfo l_adminUserEmailEventHandler)
    (cl-block jreturn
        (setf l_adminEmailSubject (jm_get_1 (JR.lexicalField this 'f_hashMap) "Subject"))
        (setf l_adminEmailTextBody (jm_get_1 (JR.lexicalField this 'f_hashMap) "Body"))
        (setf l_adminBasicEmailInfo (AdminEmailInfo.jnew_2 l_adminEmailSubject l_adminEmailTextBody))
        (setf l_adminEmailInfo (EmailInfo.jnew_1 l_adminBasicEmailInfo))
        (setf l_adminUserEmailEventHandler (jm_getInstance_2 (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_INSTALLER)))
        (jm_receiveEmailInfo_2 l_adminUserEmailEventHandler (UserEmailEventNameData.jstatic_INSTALLER) l_adminEmailInfo))))
(JR.inheritStatics "BasicTextEmailHelper" "TagHelper")


(JR.classPackage "BasicTextEmailHelper" "admin.taghelpers")

