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
;;;; package org.allbinary.business.user.modules

(defclass UserFactory (JObject)
  ())

(JR.registerInterfaces (quote UserFactory) (quote (UserFactoryInterface )))

    
(defun UserFactory.jnew_0 ()
  (let ((this (make-instance 'UserFactory)))
    (UserFactory.jinit_0 this)
    this))

(defun UserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this UserFactory) l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (User.jnew_1 l_hashMap)))))
(JR.inheritStatics "UserFactory" "UserFactoryInterface")


(JR.classPackage "UserFactory" "org.allbinary.business.user.modules")

