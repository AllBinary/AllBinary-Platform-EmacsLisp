;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package admin.taghelpers

(defclass BasicTable (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote BasicTable) (quote (BasicTableInterface )))

(defun BasicTable.jnew_0 ()
  (let ((this (make-instance 'BasicTable)))
    (BasicTable.jinit_0 this)
    this))

(defun BasicTable.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this BasicTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this BasicTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this BasicTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this BasicTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "BasicTable" "BasicTableInterface")


(JR.classPackage "BasicTable" "admin.taghelpers")

