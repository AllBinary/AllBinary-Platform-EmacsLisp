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
;;;; package org.allbinary.logic.communication.http.request

(defclass MultipartRequestParamsData (JObject)
  ())

(defvar MultipartRequestParamsData.jcell_HASHMAP :jnone)
(defun MultipartRequestParamsData.jstatic_HASHMAP ()
  (when (eq MultipartRequestParamsData.jcell_HASHMAP :jnone) (setq MultipartRequestParamsData.jcell_HASHMAP nil) (setq MultipartRequestParamsData.jcell_HASHMAP "MULTIPART_REQUEST_HASHMAP"))
  MultipartRequestParamsData.jcell_HASHMAP)
(defun MultipartRequestParamsData.jset_HASHMAP (value) (setq MultipartRequestParamsData.jcell_HASHMAP value))
(gv-define-simple-setter MultipartRequestParamsData.jstatic_HASHMAP MultipartRequestParamsData.jset_HASHMAP)

    
(defun MultipartRequestParamsData.jnew_0 ()
  (let ((this (make-instance 'MultipartRequestParamsData)))
    (MultipartRequestParamsData.jinit_0 this)
    this))

(defun MultipartRequestParamsData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "MultipartRequestParamsData" "org.allbinary.logic.communication.http.request")

