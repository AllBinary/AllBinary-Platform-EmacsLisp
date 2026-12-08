;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.logic.system.security.crypt.jcehelper

(defclass NoCrypt (JObject)
  ())

(JR.registerInterfaces (quote NoCrypt) (quote (CryptInterface )))

(defun NoCrypt.jnew_0 ()
  (let ((this (make-instance 'NoCrypt)))
    (NoCrypt.jinit_0 this)
    this))

(defun NoCrypt.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this NoCrypt) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_array))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this NoCrypt) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_array))))
(JR.inheritStatics "NoCrypt" "CryptInterface")


(JR.classPackage "NoCrypt" "org.allbinary.logic.system.security.crypt.jcehelper")

