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
;;;; package org.allbinary.bundle.logic.system.loader

(defclass CryptServiceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_cryptService :initform nil)))

(JR.registerInterfaces (quote CryptServiceFactory) (quote (ServiceFactory )))

    
(defun CryptServiceFactory.jnew_0 ()
  (let ((this (make-instance 'CryptServiceFactory)))
    (CryptServiceFactory.jinit_0 this)
    this))

(defun CryptServiceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_cryptService) (CryptService.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getService_2) (cl-defgeneric jm_getService_2 (this p1 p2)))
(cl-defmethod jm_getService_2 ((this CryptServiceFactory) l_bundle l_registration)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getService")
        (cl-return-from jreturn (JR.lexicalField this 'f_cryptService)))))

    
(unless (fboundp 'jm_ungetService_3) (cl-defgeneric jm_ungetService_3 (this p1 p2 p3)))
(cl-defmethod jm_ungetService_3 ((this CryptServiceFactory) l_bundle l_registration l_service)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "CryptServiceFactory" "ServiceFactory")


(JR.classPackage "CryptServiceFactory" "org.allbinary.bundle.logic.system.loader")

