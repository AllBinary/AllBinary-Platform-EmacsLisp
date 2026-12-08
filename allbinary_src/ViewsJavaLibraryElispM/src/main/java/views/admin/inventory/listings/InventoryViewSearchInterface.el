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

(defclass InventoryViewSearchInterface (JObject)
  ())

(defun InventoryViewSearchInterface.jnew_0 ()
  (let ((this (make-instance 'InventoryViewSearchInterface)))
    (InventoryViewSearchInterface.jinit_0 this)
    this))

(defun InventoryViewSearchInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_searchSingleStaticPage_0) (cl-defgeneric jm_searchSingleStaticPage_0 (this)))
(cl-defmethod jm_searchSingleStaticPage_0 ((this InventoryViewSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "searchSingleStaticPage")))

    
(unless (fboundp 'jm_searchSingleDynamicPage_0) (cl-defgeneric jm_searchSingleDynamicPage_0 (this)))
(cl-defmethod jm_searchSingleDynamicPage_0 ((this InventoryViewSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "searchSingleDynamicPage")))

    
(unless (fboundp 'jm_search_0) (cl-defgeneric jm_search_0 (this)))
(cl-defmethod jm_search_0 ((this InventoryViewSearchInterface))
  (JR.throw (JR.newException "AbstractMethodError" "search")))

    
(unless (fboundp 'jm_getProduct_1) (cl-defgeneric jm_getProduct_1 (this p1)))
(cl-defmethod jm_getProduct_1 ((this InventoryViewSearchInterface) l_product)
  (JR.throw (JR.newException "AbstractMethodError" "getProduct")))


(JR.classPackage "InventoryViewSearchInterface" "views.admin.inventory.listings")

