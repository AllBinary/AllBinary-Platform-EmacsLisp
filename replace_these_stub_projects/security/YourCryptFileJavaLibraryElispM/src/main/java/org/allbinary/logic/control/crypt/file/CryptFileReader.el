;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.control.crypt.file

(defclass CryptFileReader (JObject)
  ())

    
(defun CryptFileReader.jnew_2 (l_decryptedExtension l_encryptedExtension)
  (let ((this (make-instance 'CryptFileReader)))
    (CryptFileReader.jinit_2 this l_decryptedExtension l_encryptedExtension)
    this))

(defun CryptFileReader.jinit_2 (this l_decryptedExtension l_encryptedExtension)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this CryptFileReader) l_fileAbPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getInputStream_1) (cl-defgeneric jm_getInputStream_1 (this p1)))
(cl-defmethod jm_getInputStream_1 ((this CryptFileReader) l_fileAbPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "CryptFileReader" "org.allbinary.logic.control.crypt.file")

