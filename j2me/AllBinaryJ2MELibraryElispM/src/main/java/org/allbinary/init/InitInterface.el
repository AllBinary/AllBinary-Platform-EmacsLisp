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

(defclass InitInterface (JObject)
  ())

(defun InitInterface.jnew_0 ()
  (let ((this (make-instance 'InitInterface)))
    (InitInterface.jinit_0 this)
    this))

(defun InitInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InitInterface))
  (JR.throw (JR.newException "AbstractMethodError" "init")))


(JR.classPackage "InitInterface" "org.allbinary.init")

