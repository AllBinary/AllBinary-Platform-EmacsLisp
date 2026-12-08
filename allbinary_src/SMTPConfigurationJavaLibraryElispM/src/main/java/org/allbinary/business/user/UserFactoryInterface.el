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
;;;; package org.allbinary.business.user

(defclass UserFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote UserFactoryInterface) (quote (Serializable )))

(defun UserFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'UserFactoryInterface)))
    (UserFactoryInterface.jinit_0 this)
    this))

(defun UserFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this UserFactoryInterface) l_hashMap)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))
(JR.inheritStatics "UserFactoryInterface" "Serializable")


(JR.classPackage "UserFactoryInterface" "org.allbinary.business.user")

