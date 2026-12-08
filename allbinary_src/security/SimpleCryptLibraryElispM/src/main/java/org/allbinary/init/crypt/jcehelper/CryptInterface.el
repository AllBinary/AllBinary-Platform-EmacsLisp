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
;;;; package org.allbinary.init.crypt.jcehelper

(defclass CryptInterface (JObject)
  ())

(defun CryptInterface.jnew_0 ()
  (let ((this (make-instance 'CryptInterface)))
    (CryptInterface.jinit_0 this)
    this))

(defun CryptInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this CryptInterface) l_array)
  (JR.throw (JR.newException "AbstractMethodError" "encrypt")))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this CryptInterface) l_array)
  (JR.throw (JR.newException "AbstractMethodError" "decrypt")))


(JR.classPackage "CryptInterface" "org.allbinary.init.crypt.jcehelper")

