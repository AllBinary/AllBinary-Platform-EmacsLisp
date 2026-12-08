;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass BundleException (Exception)
  ())

(defun BundleException.jnew_0 ()
  (let ((this (make-instance 'BundleException)))
    (BundleException.jinit_0 this)
    this))

(defun BundleException.jinit_0 (this)
  (JR.superInit "Exception" 0 this)
  this)
(JR.inheritStatics "BundleException" "Exception")


(JR.classPackage "BundleException" "org.osgi.framework")

