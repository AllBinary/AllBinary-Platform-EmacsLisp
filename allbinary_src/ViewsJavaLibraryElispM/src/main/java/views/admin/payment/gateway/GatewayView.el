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

(defclass GatewayView (PaymentGatewayViewAbstract)
  ((f_logUtil :initform nil)))

    
(defun GatewayView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'GatewayView)))
    (GatewayView.jinit_1 this l_transformInfoInterface)
    this))

(defun GatewayView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PaymentGatewayViewAbstract" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this GatewayView) l_request)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote PaymentGatewayViewAbstract) (function jm_getFormData_1) this l_request)
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (jm_getName_0 (jm_getPaymentGatewayPrimaryKey_0 this)))
            (progn
            (jm_setName_1 (jm_getPaymentGatewayPrimaryKey_0 this) (jm_getPaymentMethod_0 (jm_getWeblisketSession_0 this))))))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this GatewayView))
  (let (l_paymentGatewayInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayInterface (jm_getPaymentGatewayInterface_2 (PaymentGatewayEntityFactory.jm_getInstance_0) (jm_getStoreName_0 (jm_getPaymentGatewayPrimaryKey_0 this)) (jm_get_1 (BasicPaymentTypeUtil.jm_getInstance_0) (jm_getName_0 (jm_getPaymentGatewayPrimaryKey_0 this)))))
            (cl-return-from jreturn (jm_view_0 (PaymentGatewayComponent.jnew_2 (jm_getTransformInfoInterface_0 this) l_paymentGatewayInterface)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "edit()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GatewayView" "PaymentGatewayViewAbstract")


(JR.classPackage "GatewayView" "views.admin.payment.gateway")

