;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.logic.control.crypt.jcehelper

(defclass AbCrypt (JObject)
  ())

    
(defun AbCrypt.jnew_2 (l_algorithm l_key)
  (let ((this (make-instance 'AbCrypt)))
    (AbCrypt.jinit_2 this l_algorithm l_key)
    this))

(defun AbCrypt.jinit_2 (this l_algorithm l_key)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this AbCrypt) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this AbCrypt) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_mutilate_1) (cl-defgeneric jm_mutilate_1 (this p1)))
(cl-defmethod jm_mutilate_1 ((this AbCrypt) l_array)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "AbCrypt" "org.allbinary.logic.control.crypt.jcehelper")

