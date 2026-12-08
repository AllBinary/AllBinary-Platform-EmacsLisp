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
;;;; package views.admin.payment.gateway

(defclass PaymentGatewayComponent (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_paymentGatewayInterface :initform nil)))

    
(defun PaymentGatewayComponent.jnew_2 (l_transformInfoInterface l_paymentGatewayInterface)
  (let ((this (make-instance 'PaymentGatewayComponent)))
    (PaymentGatewayComponent.jinit_2 this l_transformInfoInterface l_paymentGatewayInterface)
    this))

(defun PaymentGatewayComponent.jinit_2 (this l_transformInfoInterface l_paymentGatewayInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_paymentGatewayInterface) l_paymentGatewayInterface)))
  this)

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this PaymentGatewayComponent))
  (let (l_paymentType l_paymentGatewayDomNodeFactoryInterface l_domNodeInterface)
    (cl-block jreturn
        (setf l_paymentType (jm_get_1 (BasicPaymentTypeUtil.jm_getInstance_0) (jm_getName_0 (JR.lexicalField this 'f_paymentGatewayInterface))))
        (setf l_paymentGatewayDomNodeFactoryInterface (jm_getPaymentGatewayDomNodeFactoryInterface_0 l_paymentType))
        (setf l_domNodeInterface (jm_getInstance_1 l_paymentGatewayDomNodeFactoryInterface (JR.lexicalField this 'f_paymentGatewayInterface)))
        (jm_addDomNodeInterface_1 this l_domNodeInterface))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this PaymentGatewayComponent))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view payment gateway")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentGatewayComponent" "HttpStoreComponentView")


(JR.classPackage "PaymentGatewayComponent" "views.admin.payment.gateway")

