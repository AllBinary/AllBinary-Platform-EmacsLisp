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
;;;; package org.apache.xmlrpc

(defclass NullXmlRpcHandler (JObject)
  ())

(JR.registerInterfaces (quote NullXmlRpcHandler) (quote (XmlRpcHandler )))

(defvar NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER :jnone)
(defun NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER ()
  (when (eq NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER :jnone) (setq NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER nil) (setq NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER (NullXmlRpcHandler.jnew_0)))
  NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER)
(defun NullXmlRpcHandler.jset_NULL_XML_RPC_HANDLER (value) (setq NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER value))
(gv-define-simple-setter NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER NullXmlRpcHandler.jset_NULL_XML_RPC_HANDLER)

(defun NullXmlRpcHandler.jnew_0 ()
  (let ((this (make-instance 'NullXmlRpcHandler)))
    (NullXmlRpcHandler.jinit_0 this)
    this))

(defun NullXmlRpcHandler.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_execute_2) (cl-defgeneric jm_execute_2 (this p1 p2)))
(cl-defmethod jm_execute_2 ((this NullXmlRpcHandler) l_method l_params)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))
(JR.inheritStatics "NullXmlRpcHandler" "XmlRpcHandler")


(JR.classPackage "NullXmlRpcHandler" "org.apache.xmlrpc")

