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

(defclass ModifyTable (JObject)
  ((f_commonStrings :initform nil)
   (f_tagStrings :initform nil)))

(JR.registerInterfaces (quote ModifyTable) (quote (ModifyTableInterface )))

(defun ModifyTable.jnew_0 ()
  (let ((this (make-instance 'ModifyTable)))
    (ModifyTable.jinit_0 this)
    this))

(defun ModifyTable.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_tagStrings) (TagStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this ModifyTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this ModifyTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this ModifyTable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "ModifyTable" "ModifyTableInterface")


(JR.classPackage "ModifyTable" "admin.taghelpers")

