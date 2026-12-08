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

(defclass TransformStoreDocumentFactory (JObject)
  ())

    
(defun TransformStoreDocumentFactory.jnew_0 ()
  (let ((this (make-instance 'TransformStoreDocumentFactory)))
    (TransformStoreDocumentFactory.jinit_0 this)
    this))

(defun TransformStoreDocumentFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TransformStoreDocumentFactory.jm_getInstance_2 (l_pageContext l_weblisketSession)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformStoreDocument.jnew_2 l_pageContext l_weblisketSession)))))

    
(defun TransformStoreDocumentFactory.jm_getInstance_1 (l_searchRequest)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformStoreDocument.jnew_1 l_searchRequest)))))


(JR.classPackage "TransformStoreDocumentFactory" "org.allbinary.logic.visual.transform.data")

