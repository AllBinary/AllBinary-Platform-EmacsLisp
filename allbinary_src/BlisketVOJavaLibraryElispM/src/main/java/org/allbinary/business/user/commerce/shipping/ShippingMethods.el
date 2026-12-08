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

(defclass ShippingMethods (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_shippingVector :initform nil)
   (f_defaultShippingMethodInterface :initform nil)))

(JR.registerInterfaces (quote ShippingMethods) (quote (ShippingMethodsInterface )))

    
(defun ShippingMethods.jnew_2 (l_abeClientInformation l_storeFrontInterface)
  (let ((this (make-instance 'ShippingMethods)))
    (ShippingMethods.jinit_2 this l_abeClientInformation l_storeFrontInterface)
    this))

(defun ShippingMethods.jinit_2 (this l_abeClientInformation l_storeFrontInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_defaultShippingMethodInterface) (jm_getDefaultInstance_0 (ShippingMethodsFactory.jnew_2 l_abeClientInformation l_storeFrontInterface)))
        (setf (JR.lexicalField this 'f_shippingVector) (jm_getInstance_0 (ShippingMethodsFactory.jnew_2 l_abeClientInformation l_storeFrontInterface)))))
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this ShippingMethods))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shippingVector)))))

    
(unless (fboundp 'jm_getShippingInterface_1) (cl-defgeneric jm_getShippingInterface_1 (this p1)))
(cl-defmethod jm_getShippingInterface_1 ((this ShippingMethods) l_name)
  (let (l_shipping l_size l_index l_error)
    (cl-block jreturn
        (setf l_shipping nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_shippingVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_shipping (jm_get_1 (JR.lexicalField this 'f_shippingVector) l_index))
            (if (= (JR.compareTo l_name (jm_getName_0 l_shipping)) 0)
                (progn
                (cl-return-from jreturn l_shipping))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_error (JR.concat "Error Finding Shipping: " l_name))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SHIPPINGERROR))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getShippingInterface(String name)")))
        (JR.throw (JR.newException "Exception" l_error)))))

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this ShippingMethods))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_defaultShippingMethodInterface)))))
(JR.inheritStatics "ShippingMethods" "ShippingMethodsInterface")


(JR.classPackage "ShippingMethods" "org.allbinary.business.user.commerce.shipping")

