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
;;;; package org.allbinary.data.tables.user.quoterequest

(defclass QuoteRequestEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote QuoteRequestEntityInterface) (quote (BasicDataTableInterface )))

(defun QuoteRequestEntityInterface.jnew_0 ()
  (let ((this (make-instance 'QuoteRequestEntityInterface)))
    (QuoteRequestEntityInterface.jinit_0 this)
    this))

(defun QuoteRequestEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this QuoteRequestEntityInterface) l_userName l_id)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_getIds_1) (cl-defgeneric jm_getIds_1 (this p1)))
(cl-defmethod jm_getIds_1 ((this QuoteRequestEntityInterface) l_userName)
  (JR.throw (JR.newException "AbstractMethodError" "getIds")))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this QuoteRequestEntityInterface) l_key l_value)
  (JR.throw (JR.newException "AbstractMethodError" "deleteWhere")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this QuoteRequestEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this QuoteRequestEntityInterface) l_userName l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "QuoteRequestEntityInterface" "BasicDataTableInterface")


(JR.classPackage "QuoteRequestEntityInterface" "org.allbinary.data.tables.user.quoterequest")

