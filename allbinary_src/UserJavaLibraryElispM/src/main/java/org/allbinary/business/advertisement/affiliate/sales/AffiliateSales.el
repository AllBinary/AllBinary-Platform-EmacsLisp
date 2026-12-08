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
;;;; package org.allbinary.business.advertisement.affiliate.sales

(defclass AffiliateSales (JObject)
  ())

    
(defun AffiliateSales.jnew_0 ()
  (let ((this (make-instance 'AffiliateSales)))
    (AffiliateSales.jinit_0 this)
    this))

(defun AffiliateSales.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AffiliateSales))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "AffiliateSales" "org.allbinary.business.advertisement.affiliate.sales")

