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
;;;; package org.allbinary.thirdparty.store

(defclass LongArrayIdentifierInterface (JObject)
  ())

(defun LongArrayIdentifierInterface.jnew_0 ()
  (let ((this (make-instance 'LongArrayIdentifierInterface)))
    (LongArrayIdentifierInterface.jinit_0 this)
    this))

(defun LongArrayIdentifierInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLongArrayIdentifier_0) (cl-defgeneric jm_getLongArrayIdentifier_0 (this)))
(cl-defmethod jm_getLongArrayIdentifier_0 ((this LongArrayIdentifierInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLongArrayIdentifier")))


(JR.classPackage "LongArrayIdentifierInterface" "org.allbinary.thirdparty.store")

