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
;;;; package org.allbinary.business.user.subscription

(defclass Subscription (JObject)
  ())

    
(defun Subscription.jnew_0 ()
  (let ((this (make-instance 'Subscription)))
    (Subscription.jinit_0 this)
    this))

(defun Subscription.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isSubscribed_0) (cl-defgeneric jm_isSubscribed_0 (this)))
(cl-defmethod jm_isSubscribed_0 ((this Subscription))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "Subscription" "org.allbinary.business.user.subscription")

