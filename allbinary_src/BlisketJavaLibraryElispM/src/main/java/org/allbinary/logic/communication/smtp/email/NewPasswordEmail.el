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
;;;; package org.allbinary.logic.communication.smtp.email

(defclass NewPasswordEmail (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_abeClientInformation :initform nil)
   (f_userInterface :initform nil)
   (f_newPassword :initform nil)))

    
(defun NewPasswordEmail.jnew_3 (l_abeClientInformation l_userInterface l_newPassword)
  (let ((this (make-instance 'NewPasswordEmail)))
    (NewPasswordEmail.jinit_3 this l_abeClientInformation l_userInterface l_newPassword)
    this))

(defun NewPasswordEmail.jinit_3 (this l_abeClientInformation l_userInterface l_newPassword)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_userInterface) l_userInterface)
        (setf (JR.lexicalField this 'f_newPassword) l_newPassword)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this NewPasswordEmail))
  (let ()
    (cl-block jreturn
        (jm_notifyStoreAdmin_0 this)
        (jm_notifyUser_0 this))))

    
(unless (fboundp 'jm_notifyStoreAdmin_0) (cl-defgeneric jm_notifyStoreAdmin_0 (this)))
(cl-defmethod jm_notifyStoreAdmin_0 ((this NewPasswordEmail))
  (let (l_emailSubject l_emailBody l_basicEmailInfo l_emailInfo l_adminUserEmailEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "notifyStoreAdmin" this "notifyStoreAdmin")))
            (setf l_emailSubject (JR.concat "New Password For User: " (jm_getUserName_0 (JR.lexicalField this 'f_userInterface))))
            (setf l_emailBody (JR.concat "New Password: " (JR.lexicalField this 'f_newPassword)))
            (setf l_basicEmailInfo (AdminEmailInfo.jnew_2 l_emailSubject l_emailBody))
            (setf l_emailInfo (EmailInfo.jnew_1 l_basicEmailInfo))
            (setf l_adminUserEmailEventHandler (jm_getInstance_2 (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_NEWPASSWORD)))
            (jm_receiveEmailInfo_2 l_adminUserEmailEventHandler (UserEmailEventNameData.jstatic_NEWPASSWORD) l_emailInfo)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "emailAdmin" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_notifyUser_0) (cl-defgeneric jm_notifyUser_0 (this)))
(cl-defmethod jm_notifyUser_0 ((this NewPasswordEmail))
  (let (l_subject l_body l_basicEmailInfo l_emailInfo l_userEmailEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Email User" this "notifyUser()")))
            (setf l_subject "New Password")
            (setf l_body (JR.concat "New Password: " (JR.lexicalField this 'f_newPassword)))
            (setf l_basicEmailInfo (AdminEmailInfo.jnew_2 l_subject l_body))
            (setf l_emailInfo (EmailInfo.jnew_1 l_basicEmailInfo))
            (setf l_userEmailEventHandler (jm_getInstance_3 (UserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_NEWPASSWORD) (JR.lexicalField this 'f_userInterface)))
            (jm_receiveEmailInfo_2 l_userEmailEventHandler (UserEmailEventNameData.jstatic_NEWPASSWORD) l_emailInfo)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "notifyUser" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "NewPasswordEmail" "org.allbinary.logic.communication.smtp.email")

