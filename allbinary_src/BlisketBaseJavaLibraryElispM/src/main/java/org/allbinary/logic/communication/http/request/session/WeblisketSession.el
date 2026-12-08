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
;;;; package org.allbinary.logic.communication.http.request.session

(defclass WeblisketSession (JObject)
  ((f_session :initform nil)))

(JR.registerInterfaces (quote WeblisketSession) (quote (WeblisketSessionInterface )))

    
(defun WeblisketSession.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'WeblisketSession)))
    (WeblisketSession.jinit_2 this l_hashMap l_pageContext)
    this))

(defun WeblisketSession.jinit_2 (this l_hashMap l_pageContext)
  (JR.overload (list
    (list (function WeblisketSession.jinit_2__1) (list "?" "L:HashMap" "L:PageContext"))
    (list (function WeblisketSession.jinit_2__2) (list "?" "L:HashMap" "L:HttpServletRequest"))) this l_hashMap l_pageContext))

(defun WeblisketSession.jinit_2__1 (this l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (WeblisketSession.jinit_2 this l_hashMap (jm_getRequest_0 l_pageContext))))
  this)

    
(defun WeblisketSession.jinit_2__2 (this l_hashMap l_httpServletRequest)
    
  (let (l_propertiesHashMap l_request)
    (cl-block jreturn
        (setf l_propertiesHashMap l_hashMap)
        (setf l_request l_httpServletRequest)
        (setf (JR.lexicalField this 'f_session) (jm_getSession_1 l_request t))
        (if (null (jm_getStoreName_0 this))
            (progn
            (jm_setStoreName_1 this (jm_get_1 l_propertiesHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))))))
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getId_0 (JR.lexicalField this 'f_session))))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this WeblisketSession) l_password)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (UserData.jstatic_PASSWORD) l_password))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this WeblisketSession) l_userName)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (UserData.jstatic_USERNAME) l_userName))))

    
(unless (fboundp 'jm_setPaymentMethod_1) (cl-defgeneric jm_setPaymentMethod_1 (this p1)))
(cl-defmethod jm_setPaymentMethod_1 ((this WeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (JR.toString (PaymentGatewayData.jstatic_NAME)) l_value))))

    
(unless (fboundp 'jm_setAuthenticated_0) (cl-defgeneric jm_setAuthenticated_0 (this)))
(cl-defmethod jm_setAuthenticated_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE_STRING)))))

    
(unless (fboundp 'jm_setRole_1) (cl-defgeneric jm_setRole_1 (this p1)))
(cl-defmethod jm_setRole_1 ((this WeblisketSession) l_aRole)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (JR.toString (UserRoleData.jstatic_NAME)) l_aRole))))

    
(unless (fboundp 'jm_setAttempts_1) (cl-defgeneric jm_setAttempts_1 (this p1)))
(cl-defmethod jm_setAttempts_1 ((this WeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_ATTEMPTS) l_value))))

    
(unless (fboundp 'jm_setTimeout_1) (cl-defgeneric jm_setTimeout_1 (this p1)))
(cl-defmethod jm_setTimeout_1 ((this WeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_TIMEOUT) l_value))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this WeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_value))))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (GLOBALS2.jstatic_WEBAPPPATH))))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (UserData.jstatic_USERNAME))))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (UserData.jstatic_PASSWORD))))))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (JR.toString (PaymentGatewayData.jstatic_NAME)))))))

    
(unless (fboundp 'jm_getAuthentication_0) (cl-defgeneric jm_getAuthentication_0 (this)))
(cl-defmethod jm_getAuthentication_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED))))))

    
(unless (fboundp 'jm_getAttempts_0) (cl-defgeneric jm_getAttempts_0 (this)))
(cl-defmethod jm_getAttempts_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_ATTEMPTS))))))

    
(unless (fboundp 'jm_getTimeout_0) (cl-defgeneric jm_getTimeout_0 (this)))
(cl-defmethod jm_getTimeout_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_TIMEOUT))))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAttribute_1 (JR.lexicalField this 'f_session) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))))))

    
(unless (fboundp 'jm_getRole_0) (cl-defgeneric jm_getRole_0 (this)))
(cl-defmethod jm_getRole_0 ((this WeblisketSession))
  (let (l_userRole)
    (cl-block jreturn
        (setf l_userRole (jm_getAttribute_1 (JR.lexicalField this 'f_session) (JR.toString (UserRoleData.jstatic_NAME))))
        (if (not (null l_userRole))
            (progn
            (cl-return-from jreturn (UserRoleB.jm_getRole_1 (jm_getRole_0 (jm_getBasicUserRole_0 l_userRole)))))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getOrder_0) (cl-defgeneric jm_getOrder_0 (this)))
(cl-defmethod jm_getOrder_0 ((this WeblisketSession))
  (let (l_storeFrontInterface l_basketName l_orderInterface)
    (cl-block jreturn
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 this)))
        (setf l_basketName (jm_getBasketName_0 l_storeFrontInterface))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_basketName))
            (progn
            (setf l_orderInterface (jm_getAttribute_1 (JR.lexicalField this 'f_session) l_basketName))
            (if (null l_orderInterface)
                (progn
                (setf l_orderInterface (Order.jnew_1 (Basket.jnew_0)))))
            (jm_setAttribute_2 (JR.lexicalField this 'f_session) l_basketName l_orderInterface)
            (cl-return-from jreturn l_orderInterface))
            (progn
            (JR.throw (JR.newException "Exception" "Basket Name Not Found")))))))

    
(unless (fboundp 'jm_setAuthenticated_1) (cl-defgeneric jm_setAuthenticated_1 (this p1)))
(cl-defmethod jm_setAuthenticated_1 ((this WeblisketSession) l_value)
  (let ()
    (cl-block jreturn
        (jm_setAttribute_2 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE_STRING)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_AUTHENTICATED))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (WeblisketSessionData.jstatic_TIMEOUT))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (JR.toString (UserRoleData.jstatic_NAME)))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_session) (UserData.jstatic_USERNAME)))))

    
(unless (fboundp 'jm_getCreationTime_0) (cl-defgeneric jm_getCreationTime_0 (this)))
(cl-defmethod jm_getCreationTime_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCreationTime_0 (JR.lexicalField this 'f_session))))))

    
(unless (fboundp 'jm_getLastAccessedTime_0) (cl-defgeneric jm_getLastAccessedTime_0 (this)))
(cl-defmethod jm_getLastAccessedTime_0 ((this WeblisketSession))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getLastAccessedTime_0 (JR.lexicalField this 'f_session))))))

    
(unless (fboundp 'jm_removeBasket_0) (cl-defgeneric jm_removeBasket_0 (this)))
(cl-defmethod jm_removeBasket_0 ((this WeblisketSession))
  (let (l_storeFrontInterface l_basketName)
    (cl-block jreturn
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 this)))
        (setf l_basketName (jm_getBasketName_0 l_storeFrontInterface))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_basketName))
            (progn
            (jm_removeAttribute_1 (JR.lexicalField this 'f_session) l_basketName))))))
(JR.inheritStatics "WeblisketSession" "WeblisketSessionInterface")


(JR.classPackage "WeblisketSession" "org.allbinary.logic.communication.http.request.session")

