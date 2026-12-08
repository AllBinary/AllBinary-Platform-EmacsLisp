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
;;;; package org.allbinary.data.tree.dom.document.mapping

(defclass DomDocumentMappingInterface (JObject)
  ())

(defun DomDocumentMappingInterface.jnew_0 ()
  (let ((this (make-instance 'DomDocumentMappingInterface)))
    (DomDocumentMappingInterface.jinit_0 this)
    this))

(defun DomDocumentMappingInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this DomDocumentMappingInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toXmlDoc")))


(JR.classPackage "DomDocumentMappingInterface" "org.allbinary.data.tree.dom.document.mapping")

