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
;;;; package org.allbinary.system

;NoPlatform
(defclass Memory (JObject)
  ())

(defun Memory.jnew_0 ()
  (let ((this (make-instance 'Memory)))
    (Memory.jinit_0 this)
    this))

(defun Memory.jinit_0 (this)
  this)

    
(defun Memory.jm_getInfo_0 ()
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "Memory" "org.allbinary.system")

