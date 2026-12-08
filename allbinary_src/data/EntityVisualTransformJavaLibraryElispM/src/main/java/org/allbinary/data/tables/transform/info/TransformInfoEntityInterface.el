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
;;;; package org.allbinary.data.tables.transform.info

(defclass TransformInfoEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoEntityInterface) (quote (BasicDataTableInterface )))

(defun TransformInfoEntityInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoEntityInterface)))
    (TransformInfoEntityInterface.jinit_0 this)
    this))

(defun TransformInfoEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_3) (cl-defgeneric jm_get_3 (this p1 p2 p3)))
(cl-defmethod jm_get_3 ((this TransformInfoEntityInterface) l_name l_propertiesHashMap l_pageContext)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_getObjectConfigs_1) (cl-defgeneric jm_getObjectConfigs_1 (this p1)))
(cl-defmethod jm_getObjectConfigs_1 ((this TransformInfoEntityInterface) l_storeName)
  (JR.throw (JR.newException "AbstractMethodError" "getObjectConfigs")))

    
(unless (fboundp 'jm_getNames_1) (cl-defgeneric jm_getNames_1 (this p1)))
(cl-defmethod jm_getNames_1 ((this TransformInfoEntityInterface) l_storeName)
  (JR.throw (JR.newException "AbstractMethodError" "getNames")))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this TransformInfoEntityInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this TransformInfoEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this TransformInfoEntityInterface) l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "TransformInfoEntityInterface" "BasicDataTableInterface")


(JR.classPackage "TransformInfoEntityInterface" "org.allbinary.data.tables.transform.info")

