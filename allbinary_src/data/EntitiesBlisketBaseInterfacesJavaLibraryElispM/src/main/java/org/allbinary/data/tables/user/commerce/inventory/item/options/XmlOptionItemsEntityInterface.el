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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item.options

(defclass XmlOptionItemsEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote XmlOptionItemsEntityInterface) (quote (BasicDataTableInterface )))

(defun XmlOptionItemsEntityInterface.jnew_0 ()
  (let ((this (make-instance 'XmlOptionItemsEntityInterface)))
    (XmlOptionItemsEntityInterface.jinit_0 this)
    this))

(defun XmlOptionItemsEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this XmlOptionItemsEntityInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this XmlOptionItemsEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this XmlOptionItemsEntityInterface) l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "XmlOptionItemsEntityInterface" "BasicDataTableInterface")


(JR.classPackage "XmlOptionItemsEntityInterface" "org.allbinary.data.tables.user.commerce.inventory.item.options")

