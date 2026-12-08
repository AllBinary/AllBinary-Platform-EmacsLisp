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
;;;; package admin.taghelpers

(defclass PaymentProcessHelper (TagHelper)
  ((f_paymentProcessorComponent :initform nil)))

    
(defun PaymentProcessHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'PaymentProcessHelper)))
    (PaymentProcessHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun PaymentProcessHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    
  (let (l_transformInfoInterface)
    (cl-block jreturn
        (setf l_transformInfoInterface (TransformInfoHttpFactory.jm_getInstance_2 l_propertiesHashMap l_pageContext))
        (setf (JR.lexicalField this 'f_paymentProcessorComponent) (PaymentProcessorComponent.jnew_1 l_transformInfoInterface))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this PaymentProcessHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_view_0 (JR.lexicalField this 'f_paymentProcessorComponent))))))
(JR.inheritStatics "PaymentProcessHelper" "TagHelper")


(JR.classPackage "PaymentProcessHelper" "admin.taghelpers")

