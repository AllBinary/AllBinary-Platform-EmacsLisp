;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.control.crypt.file

(defclass CryptFileWriter (JObject)
  ())

    
(defun CryptFileWriter.jnew_2 (l_decryptedExtension l_encryptedExtension)
  (let ((this (make-instance 'CryptFileWriter)))
    (CryptFileWriter.jinit_2 this l_decryptedExtension l_encryptedExtension)
    this))

(defun CryptFileWriter.jinit_2 (this l_decryptedExtension l_encryptedExtension)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_write_2) (cl-defgeneric jm_write_2 (this p1 p2)))
(cl-defmethod jm_write_2 ((this CryptFileWriter) l_fileAbPath l_document)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "CryptFileWriter" "org.allbinary.logic.control.crypt.file")

