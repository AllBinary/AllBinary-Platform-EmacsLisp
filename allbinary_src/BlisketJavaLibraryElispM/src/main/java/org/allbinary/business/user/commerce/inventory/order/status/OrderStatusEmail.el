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
;;;; package org.allbinary.business.user.commerce.inventory.order.status

(defclass OrderStatusEmail (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_abeClientInformation :initform nil)
   (f_orderHistory :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_user :initform nil)))

    
(defun OrderStatusEmail.jnew_2 (l_abeClientInformation l_orderHistory)
  (let ((this (make-instance 'OrderStatusEmail)))
    (OrderStatusEmail.jinit_2 this l_abeClientInformation l_orderHistory)
    this))

(defun OrderStatusEmail.jinit_2 (this l_abeClientInformation l_orderHistory)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
  (let (l_storeName)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_orderHistory) l_orderHistory)
        (setf l_storeName (jm_getStoreName_0 l_orderHistory))
        (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))
        (setf (JR.lexicalField this 'f_user) (jm_getUser_1 (UserEntityFactory.jm_getInstance_0) (jm_getUserName_0 l_orderHistory)))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this OrderStatusEmail))
  (let ()
    (cl-block jreturn
        (jm_notifyStoreAdmin_0 this)
        (jm_notifyUser_0 this))))

    
(unless (fboundp 'jm_notifyStoreAdmin_0) (cl-defgeneric jm_notifyStoreAdmin_0 (this)))
(cl-defmethod jm_notifyStoreAdmin_0 ((this OrderStatusEmail))
  (let (l_adminEmailSubject l_adminEmailTextBody l_adminBasicEmailInfo l_storeAdminBasicEmailInfo l_storeAdminEmailInfo l_adminEmailInfo l_userEmailEventNameData l_adminUserEmailEventHandler l_storeAdminUserEmailEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Order Email" this "emailStoreAdmin")))
            (setf l_adminEmailSubject (JR.concat (JR.concat "Order " (jm_getStatus_0 (JR.lexicalField this 'f_orderHistory))) " Attempt"))
            (setf l_adminEmailTextBody (JR.concat (JR.concat (JR.concat "Order attempt: " (jm_getId_0 (JR.lexicalField this 'f_orderHistory))) " Preprocessing by: ") (jm_getUserName_0 (JR.lexicalField this 'f_user))))
            (setf l_adminBasicEmailInfo (AdminEmailInfo.jnew_2 l_adminEmailSubject l_adminEmailTextBody))
            (setf l_storeAdminBasicEmailInfo (StoreEmailInfo.jnew_3 (JR.lexicalField this 'f_storeFrontInterface) l_adminEmailSubject l_adminEmailTextBody))
            (setf l_storeAdminEmailInfo (EmailInfo.jnew_1 l_storeAdminBasicEmailInfo))
            (setf l_adminEmailInfo (EmailInfo.jnew_1 l_adminBasicEmailInfo))
            (setf l_userEmailEventNameData (UserEmailEventNameData.jm_getInstance_1 (jm_getStatus_0 (JR.lexicalField this 'f_orderHistory))))
            (setf l_adminUserEmailEventHandler (jm_getInstance_2 (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_userEmailEventNameData))
            (setf l_storeAdminUserEmailEventHandler (jm_getInstance_3 (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) l_userEmailEventNameData (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_storeFrontInterface)))
            (jm_receiveEmailInfo_2 l_storeAdminUserEmailEventHandler l_userEmailEventNameData l_storeAdminEmailInfo)
            (jm_receiveEmailInfo_2 l_adminUserEmailEventHandler l_userEmailEventNameData l_adminEmailInfo)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "emailAdmin" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_notifyUser_0) (cl-defgeneric jm_notifyUser_0 (this)))
(cl-defmethod jm_notifyUser_0 ((this OrderStatusEmail))
  (let (l_subject l_textBody l_basicEmailInfo l_emailInfo l_userEmailEventNameData l_userEmailEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Email User" this "notifyUser()")))
            (setf l_subject (JR.concat (JR.concat "Order " (jm_getStatus_0 (JR.lexicalField this 'f_orderHistory))) " Attempt"))
            (setf l_textBody (JR.concat (JR.concat (JR.concat "Order attempt: " (jm_getId_0 (JR.lexicalField this 'f_orderHistory))) " Preprocessing by: ") (jm_getUserName_0 (JR.lexicalField this 'f_user))))
            (setf l_basicEmailInfo (StoreEmailInfo.jnew_3 (JR.lexicalField this 'f_storeFrontInterface) l_subject l_textBody))
            (setf l_emailInfo (EmailInfo.jnew_1 l_basicEmailInfo))
            (setf l_userEmailEventNameData (UserEmailEventNameData.jm_getInstance_1 (jm_getStatus_0 (JR.lexicalField this 'f_orderHistory))))
            (setf l_userEmailEventHandler (jm_getInstance_3 (UserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_userEmailEventNameData (JR.lexicalField this 'f_user)))
            (jm_receiveEmailInfo_2 l_userEmailEventHandler l_userEmailEventNameData l_emailInfo)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "notifyUser" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "OrderStatusEmail" "org.allbinary.business.user.commerce.inventory.order.status")

