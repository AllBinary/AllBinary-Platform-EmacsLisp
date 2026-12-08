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
;;;; package views.admin.payment

(defclass PaymentProcessorComponent (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

    
(defun PaymentProcessorComponent.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'PaymentProcessorComponent)))
    (PaymentProcessorComponent.jinit_1 this l_transformInfoInterface)
    this))

(defun PaymentProcessorComponent.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this PaymentProcessorComponent))
  (let (l_paymentProcessorInterface l_httpTransformInfoInterface)
    (cl-block jreturn
        (setf l_paymentProcessorInterface (jm_getInstance_1 (PaymentProcessorInterfaceFactory.jm_getInstance_0) (jm_getTransformInfoInterface_0 this)))
        (jm_process_0 l_paymentProcessorInterface)
        (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
        (jm_removeBasket_0 (jm_getWeblisketSession_0 l_httpTransformInfoInterface))
        (jm_addDomNodeInterface_1 this l_paymentProcessorInterface))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this PaymentProcessorComponent))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentProcessorComponent" "HttpStoreComponentView")


(JR.classPackage "PaymentProcessorComponent" "views.admin.payment")

