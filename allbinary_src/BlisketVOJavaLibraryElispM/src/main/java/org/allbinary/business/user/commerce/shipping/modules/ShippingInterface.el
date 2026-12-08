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

(defclass ShippingInterface (JObject)
  ())

(defun ShippingInterface.jnew_0 ()
  (let ((this (make-instance 'ShippingInterface)))
    (ShippingInterface.jinit_0 this)
    this))

(defun ShippingInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCost_1) (cl-defgeneric jm_getCost_1 (this p1)))
(cl-defmethod jm_getCost_1 ((this ShippingInterface) l_order)
  (JR.throw (JR.newException "AbstractMethodError" "getCost")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this ShippingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this ShippingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDescription")))


(JR.classPackage "ShippingInterface" "org.allbinary.business.user.commerce.shipping.modules")

