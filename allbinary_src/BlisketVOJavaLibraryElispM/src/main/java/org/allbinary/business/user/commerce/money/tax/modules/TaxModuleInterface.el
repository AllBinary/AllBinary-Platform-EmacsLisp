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
;;;; package org.allbinary.business.user.commerce.money.tax.modules

(defclass TaxModuleInterface (JObject)
  ())

(defun TaxModuleInterface.jnew_0 ()
  (let ((this (make-instance 'TaxModuleInterface)))
    (TaxModuleInterface.jinit_0 this)
    this))

(defun TaxModuleInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTaxRate_2) (cl-defgeneric jm_getTaxRate_2 (this p1 p2)))
(cl-defmethod jm_getTaxRate_2 ((this TaxModuleInterface) l_streetAddress l_storeFrontInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getTaxRate")))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this TaxModuleInterface) l_streetAddress l_storeFrontInterface)
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))


(JR.classPackage "TaxModuleInterface" "org.allbinary.business.user.commerce.money.tax.modules")

