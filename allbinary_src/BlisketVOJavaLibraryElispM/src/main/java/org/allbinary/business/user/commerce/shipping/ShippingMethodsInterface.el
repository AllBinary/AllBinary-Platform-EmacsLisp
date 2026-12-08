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
;;;; package org.allbinary.business.user.commerce.shipping

(defclass ShippingMethodsInterface (JObject)
  ())

(defun ShippingMethodsInterface.jnew_0 ()
  (let ((this (make-instance 'ShippingMethodsInterface)))
    (ShippingMethodsInterface.jinit_0 this)
    this))

(defun ShippingMethodsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this ShippingMethodsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_getShippingInterface_1) (cl-defgeneric jm_getShippingInterface_1 (this p1)))
(cl-defmethod jm_getShippingInterface_1 ((this ShippingMethodsInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "getShippingInterface")))

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this ShippingMethodsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDefault")))


(JR.classPackage "ShippingMethodsInterface" "org.allbinary.business.user.commerce.shipping")

