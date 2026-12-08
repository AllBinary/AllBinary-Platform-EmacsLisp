;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass ServiceRegistration (JObject)
  ())

(defun ServiceRegistration.jnew_0 ()
  (let ((this (make-instance 'ServiceRegistration)))
    (ServiceRegistration.jinit_0 this)
    this))

(defun ServiceRegistration.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getReference_0) (cl-defgeneric jm_getReference_0 (this)))
(cl-defmethod jm_getReference_0 ((this ServiceRegistration))
  (JR.throw (JR.newException "AbstractMethodError" "getReference")))


(JR.classPackage "ServiceRegistration" "org.osgi.framework")

