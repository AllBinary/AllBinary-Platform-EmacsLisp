;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.osgi.framework

(defclass InvalidSyntaxException (Exception)
  ())

(defun InvalidSyntaxException.jnew_0 ()
  (let ((this (make-instance 'InvalidSyntaxException)))
    (InvalidSyntaxException.jinit_0 this)
    this))

(defun InvalidSyntaxException.jinit_0 (this)
  (JR.superInit "Exception" 0 this)
  this)
(JR.inheritStatics "InvalidSyntaxException" "Exception")


(JR.classPackage "InvalidSyntaxException" "org.osgi.framework")

