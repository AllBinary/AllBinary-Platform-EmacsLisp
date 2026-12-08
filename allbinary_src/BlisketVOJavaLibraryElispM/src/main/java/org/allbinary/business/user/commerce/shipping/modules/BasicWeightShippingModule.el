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

(defclass BasicWeightShippingModule (JObject)
  ((f_commonStrings :initform nil)
   (f_name :initform nil)
   (f_description :initform nil)))

(JR.registerInterfaces (quote BasicWeightShippingModule) (quote (ShippingInterface )))

    
(defun BasicWeightShippingModule.jnew_0 ()
  (let ((this (make-instance 'BasicWeightShippingModule)))
    (BasicWeightShippingModule.jinit_0 this)
    this))

(defun BasicWeightShippingModule.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_name) "Basic Shipping (5 to 7 working days)")
    (setf (slot-value this 'f_description) "We will soon provide a variety of shipping methods.")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getCost_1) (cl-defgeneric jm_getCost_1 (this p1)))
(cl-defmethod jm_getCost_1 ((this BasicWeightShippingModule) l_order)
  (let (l_basket l_money)
    (cl-block jreturn
        (setf l_basket (jm_getBasket_0 l_order))
        (setf l_money (Money.jnew_0))
        (jm_add_1 l_money (jm_getTotalWeight_0 l_basket))
        (jm_multiply_1 l_money 1)
        (jm_add_1 l_money "3.50")
        (cl-return-from jreturn l_money))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this BasicWeightShippingModule))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicWeightShippingModule))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))
(JR.inheritStatics "BasicWeightShippingModule" "ShippingInterface")


(JR.classPackage "BasicWeightShippingModule" "org.allbinary.business.user.commerce.shipping.modules")

