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
;;;; package org.allbinary.layer

(defclass AllBinaryLayerFactory (JObject)
  ((f_rectangle :initform nil)))

(JR.registerInterfaces (quote AllBinaryLayerFactory) (quote (AllBinaryLayerFactoryInterface )))

    
(defun AllBinaryLayerFactory.jnew_1 (l_rectangle)
  (let ((this (make-instance 'AllBinaryLayerFactory)))
    (AllBinaryLayerFactory.jinit_1 this l_rectangle)
    this))

(defun AllBinaryLayerFactory.jinit_1 (this l_rectangle)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle)))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this AllBinaryLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryLayer.jnew_3 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.lexicalField this 'f_rectangle) (ViewPosition.jm_getInstanceD_0))))))
(JR.inheritStatics "AllBinaryLayerFactory" "AllBinaryLayerFactoryInterface")


(JR.classPackage "AllBinaryLayerFactory" "org.allbinary.layer")

