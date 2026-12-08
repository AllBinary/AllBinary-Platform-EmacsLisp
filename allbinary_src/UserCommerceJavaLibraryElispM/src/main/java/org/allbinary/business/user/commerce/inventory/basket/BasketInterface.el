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
;;;; package org.allbinary.business.user.commerce.inventory.basket

(defclass BasketInterface (JObject)
  ())

(defun BasketInterface.jnew_0 ()
  (let ((this (make-instance 'BasketInterface)))
    (BasketInterface.jinit_0 this)
    this))

(defun BasketInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addItem_2) (cl-defgeneric jm_addItem_2 (this p1 p2)))
(cl-defmethod jm_addItem_2 ((this BasketInterface) l_id l_num)
  (JR.throw (JR.newException "AbstractMethodError" "addItem")))

    
(unless (fboundp 'jm_removeItem_1) (cl-defgeneric jm_removeItem_1 (this p1)))
(cl-defmethod jm_removeItem_1 ((this BasketInterface) l_id)
  (JR.throw (JR.newException "AbstractMethodError" "removeItem")))

    
(unless (fboundp 'jm_adjustItem_2) (cl-defgeneric jm_adjustItem_2 (this p1 p2)))
(cl-defmethod jm_adjustItem_2 ((this BasketInterface) l_id l_num)
  (JR.throw (JR.newException "AbstractMethodError" "adjustItem")))

    
(unless (fboundp 'jm_getTotalWeight_0) (cl-defgeneric jm_getTotalWeight_0 (this)))
(cl-defmethod jm_getTotalWeight_0 ((this BasketInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotalWeight")))

    
(unless (fboundp 'jm_getNumberOfItems_0) (cl-defgeneric jm_getNumberOfItems_0 (this)))
(cl-defmethod jm_getNumberOfItems_0 ((this BasketInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfItems")))

    
(unless (fboundp 'jm_getIds_0) (cl-defgeneric jm_getIds_0 (this)))
(cl-defmethod jm_getIds_0 ((this BasketInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getIds")))

    
(unless (fboundp 'jm_getItems_0) (cl-defgeneric jm_getItems_0 (this)))
(cl-defmethod jm_getItems_0 ((this BasketInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getItems")))

    
(unless (fboundp 'jm_getNumberOf_1) (cl-defgeneric jm_getNumberOf_1 (this p1)))
(cl-defmethod jm_getNumberOf_1 ((this BasketInterface) l_product)
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOf")))

    
(unless (fboundp 'jm_getSubTotal_0) (cl-defgeneric jm_getSubTotal_0 (this)))
(cl-defmethod jm_getSubTotal_0 ((this BasketInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSubTotal")))


(JR.classPackage "BasketInterface" "org.allbinary.business.user.commerce.inventory.basket")

