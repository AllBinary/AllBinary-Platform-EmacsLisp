;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass ServiceReference (JObject)
  ())

(JR.registerInterfaces (quote ServiceReference) (quote (Comparable )))

(defun ServiceReference.jnew_0 ()
  (let ((this (make-instance 'ServiceReference)))
    (ServiceReference.jinit_0 this)
    this))

(defun ServiceReference.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getProperty_1) (cl-defgeneric jm_getProperty_1 (this p1)))
(cl-defmethod jm_getProperty_1 ((this ServiceReference) l_key)
  (JR.throw (JR.newException "AbstractMethodError" "getProperty")))

    
(unless (fboundp 'jm_getPropertyKeys_0) (cl-defgeneric jm_getPropertyKeys_0 (this)))
(cl-defmethod jm_getPropertyKeys_0 ((this ServiceReference))
  (JR.throw (JR.newException "AbstractMethodError" "getPropertyKeys")))
(JR.inheritStatics "ServiceReference" "Comparable")


(JR.classPackage "ServiceReference" "org.osgi.framework")

