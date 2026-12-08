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
;;;; package views.admin.payment.gateways

(defclass PaymentGatewaysView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_paymentGatewayVector :initform nil)))

(JR.registerInterfaces (quote PaymentGatewaysView) (quote (DomNodeInterface )))

    
(defun PaymentGatewaysView.jnew_2 (l_transformInfoInterface l_gatewayVector)
  (let ((this (make-instance 'PaymentGatewaysView)))
    (PaymentGatewaysView.jinit_2 this l_transformInfoInterface l_gatewayVector)
    this))

(defun PaymentGatewaysView.jinit_2 (this l_transformInfoInterface l_gatewayVector)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_paymentGatewayVector) l_gatewayVector)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this PaymentGatewaysView) l_document)
  (let (l_storeName l_paymentGatewaysNode l_size l_paymentType l_hashMap l_paymentGatewayNode l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_storeName (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))
            (setf l_paymentGatewaysNode (jm_createElement_1 l_document (PaymentGatewaysData.jstatic_NAME)))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_paymentGatewayVector)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_paymentType (jm_get_1 (JR.lexicalField this 'f_paymentGatewayVector) l_index))
                (setf l_hashMap (jm_toHashMap_0 l_paymentType))
                (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (jm_getName_0 (jm_getBasicPaymentType_0 (jm_getDefault_1 (PaymentTypeUtil.jm_getInstance_0) l_storeName))))
                (setf l_paymentGatewayNode (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (JR.toString (PaymentGatewayData.jstatic_NAME)) l_hashMap))
                (jm_appendChild_1 l_paymentGatewaysNode l_paymentGatewayNode))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_paymentGatewaysNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this PaymentGatewaysView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this PaymentGatewaysView))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view payment gateways")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentGatewaysView" "HttpStoreComponentView")
(JR.inheritStatics "PaymentGatewaysView" "DomNodeInterface")


(JR.classPackage "PaymentGatewaysView" "views.admin.payment.gateways")

