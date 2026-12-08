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
;;;; package org.allbinary.business.user.commerce.inventory.order

(defclass OrderProcessorUtil (JObject)
  ((f_ORDER_PROCESSED :initform nil)))

(defvar OrderProcessorUtil.jcell_instance :jnone)
(defun OrderProcessorUtil.jstatic_instance ()
  (when (eq OrderProcessorUtil.jcell_instance :jnone) (setq OrderProcessorUtil.jcell_instance nil) (setq OrderProcessorUtil.jcell_instance (OrderProcessorUtil.jnew_0)))
  OrderProcessorUtil.jcell_instance)
(defun OrderProcessorUtil.jset_instance (value) (setq OrderProcessorUtil.jcell_instance value))
(gv-define-simple-setter OrderProcessorUtil.jstatic_instance OrderProcessorUtil.jset_instance)

(defun OrderProcessorUtil.jnew_0 ()
  (let ((this (make-instance 'OrderProcessorUtil)))
    (OrderProcessorUtil.jinit_0 this)
    this))

(defun OrderProcessorUtil.jinit_0 (this)
    (setf (slot-value this 'f_ORDER_PROCESSED) "Order Processed")
  this)

    
(defun OrderProcessorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OrderProcessorUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this OrderProcessorUtil) l_userName l_order)
  (let (l_orderItems l_orderHistory)
    (cl-block jreturn
        (setf l_orderItems (OrderItemsEntity.jnew_0))
        (setf l_orderHistory (OrderHistoryEntity.jnew_0))
        (jm_setId_1 l_order (jm_getNext_0 (OrderIdGenerator.jnew_0)))
        (jm_insert_2 l_orderItems l_userName l_order)
        (jm_insert_2 l_orderHistory l_userName l_order)
        (cl-return-from jreturn (JR.lexicalField this 'f_ORDER_PROCESSED)))))


(JR.classPackage "OrderProcessorUtil" "org.allbinary.business.user.commerce.inventory.order")

