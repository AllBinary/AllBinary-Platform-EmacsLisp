;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.apache.xmlrpc

(defclass XmlRpcClient (JObject)
  ((f_url :initform nil)))

(JR.registerInterfaces (quote XmlRpcClient) (quote (XmlRpcHandler )))

    
(defun XmlRpcClient.jnew_1 (l_url)
  (let ((this (make-instance 'XmlRpcClient)))
    (XmlRpcClient.jinit_1 this l_url)
    this))

(defun XmlRpcClient.jinit_1 (this l_url)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_url) (URL.jnew_1 l_url))))
  this)

    
(unless (fboundp 'jm_getURL_0) (cl-defgeneric jm_getURL_0 (this)))
(cl-defmethod jm_getURL_0 ((this XmlRpcClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_url)))))

    
(unless (fboundp 'jm_setBasicAuthentication_2) (cl-defgeneric jm_setBasicAuthentication_2 (this p1 p2)))
(cl-defmethod jm_setBasicAuthentication_2 ((this XmlRpcClient) l_user l_password)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_execute_2) (cl-defgeneric jm_execute_2 (this p1 p2)))
(cl-defmethod jm_execute_2 ((this XmlRpcClient) l_method l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_executeWithCrypt_3) (cl-defgeneric jm_executeWithCrypt_3 (this p1 p2 p3)))
(cl-defmethod jm_executeWithCrypt_3 ((this XmlRpcClient) l_method l_params l_cryptInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))
(JR.inheritStatics "XmlRpcClient" "XmlRpcHandler")


(JR.classPackage "XmlRpcClient" "org.apache.xmlrpc")

