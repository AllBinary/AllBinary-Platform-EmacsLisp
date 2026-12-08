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
;;;; package org.allbinary.input.automation

(defclass RemoteFramework (JObject)
  ())

(defun RemoteFramework.jnew_0 ()
  (let ((this (make-instance 'RemoteFramework)))
    (RemoteFramework.jinit_0 this)
    this))

(defun RemoteFramework.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_connect_1) (cl-defgeneric jm_connect_1 (this p1)))
(cl-defmethod jm_connect_1 ((this RemoteFramework) l_host)
  (JR.throw (JR.newException "AbstractMethodError" "connect")))

    
(unless (fboundp 'jm_disconnect_1) (cl-defgeneric jm_disconnect_1 (this p1)))
(cl-defmethod jm_disconnect_1 ((this RemoteFramework) l_bc)
  (JR.throw (JR.newException "AbstractMethodError" "disconnect")))

    
(unless (fboundp 'jm_getSystemProperties_1) (cl-defgeneric jm_getSystemProperties_1 (this p1)))
(cl-defmethod jm_getSystemProperties_1 ((this RemoteFramework) l_bc)
  (JR.throw (JR.newException "AbstractMethodError" "getSystemProperties")))


(JR.classPackage "RemoteFramework" "org.allbinary.input.automation")

