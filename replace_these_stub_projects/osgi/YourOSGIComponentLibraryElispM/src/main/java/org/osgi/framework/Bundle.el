;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass Bundle (JObject)
  ())

(defun Bundle.jnew_0 ()
  (let ((this (make-instance 'Bundle)))
    (Bundle.jinit_0 this)
    this))

(defun Bundle.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getSymbolicName_0) (cl-defgeneric jm_getSymbolicName_0 (this)))
(cl-defmethod jm_getSymbolicName_0 ((this Bundle))
  (JR.throw (JR.newException "AbstractMethodError" "getSymbolicName")))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this Bundle))
  (JR.throw (JR.newException "AbstractMethodError" "start")))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this Bundle) l_options)
  (JR.throw (JR.newException "AbstractMethodError" "start")))


(JR.classPackage "Bundle" "org.osgi.framework")

