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
;;;; package org.allbinary.logic.visual.transform.data

(defclass TransformDocumentInterface (JObject)
  ())

(defun TransformDocumentInterface.jnew_0 ()
  (let ((this (make-instance 'TransformDocumentInterface)))
    (TransformDocumentInterface.jinit_0 this)
    this))

(defun TransformDocumentInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getBaseNode_0) (cl-defgeneric jm_getBaseNode_0 (this)))
(cl-defmethod jm_getBaseNode_0 ((this TransformDocumentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getBaseNode")))

    
(unless (fboundp 'jm_getDoc_0) (cl-defgeneric jm_getDoc_0 (this)))
(cl-defmethod jm_getDoc_0 ((this TransformDocumentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDoc")))


(JR.classPackage "TransformDocumentInterface" "org.allbinary.logic.visual.transform.data")

