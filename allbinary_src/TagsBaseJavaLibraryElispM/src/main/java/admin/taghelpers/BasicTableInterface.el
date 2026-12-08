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
;;;; package admin.taghelpers

(defclass BasicTableInterface (JObject)
  ())

(defun BasicTableInterface.jnew_0 ()
  (let ((this (make-instance 'BasicTableInterface)))
    (BasicTableInterface.jinit_0 this)
    this))

(defun BasicTableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this BasicTableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "drop")))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this BasicTableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "create")))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this BasicTableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "restore")))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this BasicTableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "backup")))


(JR.classPackage "BasicTableInterface" "admin.taghelpers")

