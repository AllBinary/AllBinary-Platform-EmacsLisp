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
;;;; package org.osgi.framework

(defclass BaseServiceReference (JObject)
  ())

(JR.registerInterfaces (quote BaseServiceReference) (quote (ServiceReference )))

(defun BaseServiceReference.jnew_0 ()
  (let ((this (make-instance 'BaseServiceReference)))
    (BaseServiceReference.jinit_0 this)
    this))

(defun BaseServiceReference.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getProperty_1) (cl-defgeneric jm_getProperty_1 (this p1)))
(cl-defmethod jm_getProperty_1 ((this BaseServiceReference) l_key)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPropertyKeys_0) (cl-defgeneric jm_getPropertyKeys_0 (this)))
(cl-defmethod jm_getPropertyKeys_0 ((this BaseServiceReference))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this BaseServiceReference) l_o)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "BaseServiceReference" "ServiceReference")


(JR.classPackage "BaseServiceReference" "org.osgi.framework")

