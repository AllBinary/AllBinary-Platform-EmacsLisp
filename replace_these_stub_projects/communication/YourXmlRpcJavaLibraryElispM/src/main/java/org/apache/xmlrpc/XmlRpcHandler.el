;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.apache.xmlrpc

(defclass XmlRpcHandler (JObject)
  ())

(defun XmlRpcHandler.jnew_0 ()
  (let ((this (make-instance 'XmlRpcHandler)))
    (XmlRpcHandler.jinit_0 this)
    this))

(defun XmlRpcHandler.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_execute_2) (cl-defgeneric jm_execute_2 (this p1 p2)))
(cl-defmethod jm_execute_2 ((this XmlRpcHandler) l_method l_params)
  (JR.throw (JR.newException "AbstractMethodError" "execute")))


(JR.classPackage "XmlRpcHandler" "org.apache.xmlrpc")

