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

(defclass SelectExistingView (PaymentGatewayViewAbstract)
  ((f_logUtil :initform nil)))

    
(defun SelectExistingView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'SelectExistingView)))
    (SelectExistingView.jinit_1 this l_transformInfoInterface)
    this))

(defun SelectExistingView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PaymentGatewayViewAbstract" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this SelectExistingView))
  (let (l_paymentGatewayEntityInterface l_existingGateways)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayEntityInterface (PaymentGatewayEntityFactory.jm_getInstance_0))
            (setf l_existingGateways (jm_findPaymentTypeVectorByStore_1 l_paymentGatewayEntityInterface (jm_getStoreName_0 (jm_getPaymentGatewayPrimaryKey_0 this))))
            (cl-return-from jreturn (jm_view_0 (PaymentGatewaysView.jnew_2 (jm_getTransformInfoInterface_0 this) l_existingGateways)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "SelectExistingView" "PaymentGatewayViewAbstract")


(JR.classPackage "SelectExistingView" "views.admin.payment.gateways")

