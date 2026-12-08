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
;;;; package org.allbinary.data.generator

(defclass IdGeneratorInterface (JObject)
  ())

(defun IdGeneratorInterface.jnew_0 ()
  (let ((this (make-instance 'IdGeneratorInterface)))
    (IdGeneratorInterface.jinit_0 this)
    this))

(defun IdGeneratorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNext_0) (cl-defgeneric jm_getNext_0 (this)))
(cl-defmethod jm_getNext_0 ((this IdGeneratorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNext")))


(JR.classPackage "IdGeneratorInterface" "org.allbinary.data.generator")

