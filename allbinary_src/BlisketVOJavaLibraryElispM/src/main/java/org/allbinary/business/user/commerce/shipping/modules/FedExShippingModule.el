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
;;;; package org.allbinary.business.user.commerce.shipping.modules

(defclass FedExShippingModule (JObject)
  ((f_name :initform nil)
   (f_description :initform nil)))

(JR.registerInterfaces (quote FedExShippingModule) (quote (ShippingInterface )))

    
(defun FedExShippingModule.jnew_0 ()
  (let ((this (make-instance 'FedExShippingModule)))
    (FedExShippingModule.jinit_0 this)
    this))

(defun FedExShippingModule.jinit_0 (this)
    (setf (slot-value this 'f_name) "FedEx")
    (setf (slot-value this 'f_description) "Fast Mail")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getCost_1) (cl-defgeneric jm_getCost_1 (this p1)))
(cl-defmethod jm_getCost_1 ((this FedExShippingModule) l_order)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Money.jnew_0)))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this FedExShippingModule))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this FedExShippingModule))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))
(JR.inheritStatics "FedExShippingModule" "ShippingInterface")


(JR.classPackage "FedExShippingModule" "org.allbinary.business.user.commerce.shipping.modules")

