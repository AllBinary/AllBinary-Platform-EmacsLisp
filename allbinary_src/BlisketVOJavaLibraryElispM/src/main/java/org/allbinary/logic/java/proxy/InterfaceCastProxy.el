;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.logic.java.proxy

(defclass InterfaceCastProxy (JObject)
  ((f_anyType :initform nil)))

(JR.registerInterfaces (quote InterfaceCastProxy) (quote (InvocationHandler )))

    
(defun InterfaceCastProxy.jnew_1 (l_anyType)
  (let ((this (make-instance 'InterfaceCastProxy)))
    (InterfaceCastProxy.jinit_1 this l_anyType)
    this))

(defun InterfaceCastProxy.jinit_1 (this l_anyType)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anyType) l_anyType)))
  this)

    
(defun InterfaceCastProxy.jm_newInstance_1 (l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Proxy.jm_newProxyInstance_3 (jm_getClassLoader_0 (JR.className l_anyType)) (jm_getInterfaces_0 (JR.className l_anyType)) (InterfaceCastProxy.jnew_1 l_anyType))))))

    
(unless (fboundp 'jm_invoke_3) (cl-defgeneric jm_invoke_3 (this p1 p2 p3)))
(cl-defmethod jm_invoke_3 ((this InterfaceCastProxy) l_proxyObject l_proxyMethod l_proxyArgs)
  (let (l_methodName l_realMethod)
    (cl-block jreturn
        (setf l_methodName (jm_getName_0 l_proxyMethod))
        (setf l_realMethod (jm_getMethod_2 (JR.className (JR.lexicalField this 'f_anyType)) l_methodName (jm_getParameterTypes_0 l_proxyMethod)))
        (if (not (jm_isAccessible_0 l_realMethod))
            (progn
            (jm_setAccessible_1 l_realMethod t)))
        (cl-return-from jreturn (jm_invoke_2 l_proxyMethod (JR.lexicalField this 'f_anyType) l_proxyArgs)))))
(JR.inheritStatics "InterfaceCastProxy" "InvocationHandler")


(JR.classPackage "InterfaceCastProxy" "org.allbinary.logic.java.proxy")

