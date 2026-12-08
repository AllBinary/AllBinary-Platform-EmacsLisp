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
;;;; package views.admin.inventory.listings

(defclass ProductListingInterface (JObject)
  ())

(defun ProductListingInterface.jnew_0 ()
  (let ((this (make-instance 'ProductListingInterface)))
    (ProductListingInterface.jinit_0 this)
    this))

(defun ProductListingInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_generateAll_0) (cl-defgeneric jm_generateAll_0 (this)))
(cl-defmethod jm_generateAll_0 ((this ProductListingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "generateAll")))

    
(unless (fboundp 'jm_generateAll_1) (cl-defgeneric jm_generateAll_1 (this p1)))
(cl-defmethod jm_generateAll_1 ((this ProductListingInterface) l_storeName)
  (JR.throw (JR.newException "AbstractMethodError" "generateAll")))


(JR.classPackage "ProductListingInterface" "views.admin.inventory.listings")

