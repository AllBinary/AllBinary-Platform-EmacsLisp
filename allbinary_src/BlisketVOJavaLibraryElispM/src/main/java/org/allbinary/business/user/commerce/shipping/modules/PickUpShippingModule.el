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

(defclass PickUpShippingModule (JObject)
  ((f_commonStrings :initform nil)
   (f_name :initform nil)
   (f_description :initform nil)))

(JR.registerInterfaces (quote PickUpShippingModule) (quote (ShippingInterface )))

    
(defun PickUpShippingModule.jnew_0 ()
  (let ((this (make-instance 'PickUpShippingModule)))
    (PickUpShippingModule.jinit_0 this)
    this))

(defun PickUpShippingModule.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_name) "No Shipping (For Pickup Orders Only)")
    (setf (slot-value this 'f_description) "This shipping method is for pickup orders only.")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getCost_1) (cl-defgeneric jm_getCost_1 (this p1)))
(cl-defmethod jm_getCost_1 ((this PickUpShippingModule) l_order)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Money.jnew_0)))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this PickUpShippingModule))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this PickUpShippingModule))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))
(JR.inheritStatics "PickUpShippingModule" "ShippingInterface")


(JR.classPackage "PickUpShippingModule" "org.allbinary.business.user.commerce.shipping.modules")

