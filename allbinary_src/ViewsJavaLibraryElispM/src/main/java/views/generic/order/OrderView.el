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
;;;; package views.generic.order

(defclass OrderView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_request :initform nil)
   (f_order :initform nil)
   (f_orderHistory :initform nil)
   (f_basketReview :initform nil)))

(JR.registerInterfaces (quote OrderView) (quote (DomNodeInterface )))

    
(defun OrderView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'OrderView)))
    (OrderView.jinit_1 this l_transformInfoInterface)
    this))

(defun OrderView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this OrderView))
  (let (l_id)
    (cl-block jreturn
        (setf l_id (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_ID)))
        (if (null l_id)
            (progn
            (setf l_id (jm_getId_0 (jm_getOrder_0 (jm_getWeblisketSession_0 this))))))
        (setf (JR.lexicalField this 'f_order) (Order.jnew_1 (Basket.jnew_0)))
        (jm_setId_1 (JR.lexicalField this 'f_order) l_id))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this OrderView) l_document)
  (let (l_orderHistoryNode l_node)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_orderHistoryNode (jm_toXmlNode_1 (JR.lexicalField this 'f_orderHistory) l_document))
            (setf l_node (jm_createElement_1 l_document (jm_getPaymentMethod_0 (JR.lexicalField this 'f_orderHistory))))
            (jm_appendChild_1 l_orderHistoryNode (jm_toXmlNode_1 (JR.lexicalField this 'f_basketReview) l_document))
            (jm_appendChild_1 l_node l_orderHistoryNode)
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this OrderView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this OrderView))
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
(JR.inheritStatics "OrderView" "HttpStoreComponentView")
(JR.inheritStatics "OrderView" "DomNodeInterface")


(JR.classPackage "OrderView" "views.generic.order")

