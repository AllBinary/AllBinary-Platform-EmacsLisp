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
;;;; package org.allbinary.business.user.commerce.money.payment.types

(defclass AuthorizationType (JObject)
  ((f_name :initform nil)))

    
(defun AuthorizationType.jnew_1 (l_name)
  (let ((this (make-instance 'AuthorizationType)))
    (AuthorizationType.jinit_1 this l_name)
    this))

(defun AuthorizationType.jinit_1 (this l_name)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AuthorizationType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "AuthorizationType" "org.allbinary.business.user.commerce.money.payment.types")

