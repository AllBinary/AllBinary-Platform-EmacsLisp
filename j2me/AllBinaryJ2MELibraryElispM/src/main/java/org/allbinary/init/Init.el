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
;;;; package org.allbinary.init

(defclass Init (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote Init) (quote (InitInterface )))

(defun Init.jnew_0 ()
  (let ((this (make-instance 'Init)))
    (Init.jinit_0 this)
    this))

(defun Init.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this Init))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "Init" "InitInterface")


(JR.classPackage "Init" "org.allbinary.init")

