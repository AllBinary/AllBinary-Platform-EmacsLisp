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

(defclass TransformHttpRequestDocumentFactory (JObject)
  ())

    
(defun TransformHttpRequestDocumentFactory.jnew_0 ()
  (let ((this (make-instance 'TransformHttpRequestDocumentFactory)))
    (TransformHttpRequestDocumentFactory.jinit_0 this)
    this))

(defun TransformHttpRequestDocumentFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TransformHttpRequestDocumentFactory.jm_getInstance_2 (l_pageContext l_weblisketSession)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformHttpRequestDocument.jnew_2 l_pageContext l_weblisketSession)))))


(JR.classPackage "TransformHttpRequestDocumentFactory" "org.allbinary.logic.visual.transform.data")

