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
;;;; package views.admin.orderhistory

(defclass UserNameOrderHistoryView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_request :initform nil)
   (f_userName :initform nil)
   (f_shipped :initform nil)
   (f_partiallyShipped :initform nil)
   (f_processing :initform nil)
   (f_preprocessing :initform nil)
   (f_cancelled :initform nil)
   (f_ON :initform nil)))

(JR.registerInterfaces (quote UserNameOrderHistoryView) (quote (ValidationComponentInterface DomNodeInterface )))

    
(defun UserNameOrderHistoryView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'UserNameOrderHistoryView)))
    (UserNameOrderHistoryView.jinit_1 this l_transformInfoInterface)
    this))

(defun UserNameOrderHistoryView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_ON) "on") nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))
        (setf (JR.lexicalField this 'f_userName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (UserData.jstatic_USERNAME)))
        (setf (JR.lexicalField this 'f_preprocessing) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_PREPROCESSINGNAME)))
        (setf (JR.lexicalField this 'f_shipped) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_SHIPPEDNAME)))
        (setf (JR.lexicalField this 'f_partiallyShipped) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME)))
        (setf (JR.lexicalField this 'f_processing) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_PROCESSINGNAME)))
        (setf (JR.lexicalField this 'f_cancelled) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_CANCELLEDNAME)))))
  this)

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this UserNameOrderHistoryView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this UserNameOrderHistoryView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UserNameOrderHistoryView) l_document)
  (let (l_node l_orderHistoryEntity l_orderReviewVector l_size l_orderHistory l_orderHistoryNode l_orderNode l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_node (jm_createElement_1 l_document (OrderData.jstatic_ORDERS)))
            (setf l_orderHistoryEntity (OrderHistoryEntity.jnew_0))
            (setf l_orderReviewVector (jm_getOrders_1 l_orderHistoryEntity (JR.lexicalField this 'f_userName)))
            (setf l_size (jm_size_0 l_orderReviewVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_orderHistory (jm_get_1 l_orderReviewVector l_index))
                (setf l_orderHistoryNode (jm_toXmlNode_1 l_orderHistory l_document))
                (setf l_orderNode (jm_createElement_1 l_document (jm_getPaymentMethod_0 l_orderHistory)))
                (jm_appendChild_1 l_node (jm_toXmlNode_1 l_orderHistory l_document)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Attempt to View a users order history" this "view")))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_PREPROCESSINGNAME) (OrderHistoryData.jstatic_PREPROCESSING)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_PROCESSINGNAME) (OrderHistoryData.jstatic_PROCESSING)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_CANCELLEDNAME) (OrderHistoryData.jstatic_CANCELLED)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME) (OrderHistoryData.jstatic_PARTIALLYSHIPPED)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (OrderHistoryData.jstatic_SHIPPEDNAME) (OrderHistoryData.jstatic_SHIPPED)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (GLOBALS2.jstatic_VIEWNAME) (GLOBALS2.jstatic_VIEW)))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this UserNameOrderHistoryView))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Started" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
        (if (eq (jm_isValid_1 (UserName.jm_getInstance_0) (JR.lexicalField this 'f_userName)) t)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this UserNameOrderHistoryView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this UserNameOrderHistoryView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this UserNameOrderHistoryView))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_userName))
            (progn
            (cl-return-from jreturn "No User Name Specified<br />")))
        (if (eq (jm_isValid_1 (UserName.jm_getInstance_0) (JR.lexicalField this 'f_userName)) nil)
            (progn
            (cl-return-from jreturn "Invalid User Name<br />")))
        (cl-return-from jreturn "Unknown Error<br />"))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this UserNameOrderHistoryView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "UserNameOrderHistoryView" "HttpStoreComponentView")
(JR.inheritStatics "UserNameOrderHistoryView" "ValidationComponentInterface")
(JR.inheritStatics "UserNameOrderHistoryView" "DomNodeInterface")


(JR.classPackage "UserNameOrderHistoryView" "views.admin.orderhistory")

