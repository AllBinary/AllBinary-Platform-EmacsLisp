;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.apache.xmlrpc

(defclass XmlRpcException (Exception)
  ())

    
(defun XmlRpcException.jnew_2 (l_code l_message)
  (let ((this (make-instance 'XmlRpcException)))
    (XmlRpcException.jinit_2 this l_code l_message)
    this))

(defun XmlRpcException.jinit_2 (this l_code l_message)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Exception" 1 this l_message) nil)))
  this)
(JR.inheritStatics "XmlRpcException" "Exception")


(JR.classPackage "XmlRpcException" "org.apache.xmlrpc")

