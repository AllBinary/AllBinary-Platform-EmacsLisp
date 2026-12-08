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

(defclass RequestMapInterface (JObject)
  ())

(defun RequestMapInterface.jnew_0 ()
  (let ((this (make-instance 'RequestMapInterface)))
    (RequestMapInterface.jinit_0 this)
    this))

(defun RequestMapInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRequestHashMap_0) (cl-defgeneric jm_getRequestHashMap_0 (this)))
(cl-defmethod jm_getRequestHashMap_0 ((this RequestMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRequestHashMap")))


(JR.classPackage "RequestMapInterface" "org.allbinary.logic.communication.http.request")

