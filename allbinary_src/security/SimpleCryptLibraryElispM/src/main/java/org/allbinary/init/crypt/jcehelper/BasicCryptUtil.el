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

(defclass BasicCryptUtil (JObject)
  ((f_logUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_XML_START :initform nil)))

(defvar BasicCryptUtil.jcell_instance :jnone)
(defun BasicCryptUtil.jstatic_instance ()
  (when (eq BasicCryptUtil.jcell_instance :jnone) (setq BasicCryptUtil.jcell_instance nil) (setq BasicCryptUtil.jcell_instance (BasicCryptUtil.jnew_0)))
  BasicCryptUtil.jcell_instance)
(defun BasicCryptUtil.jset_instance (value) (setq BasicCryptUtil.jcell_instance value))
(gv-define-simple-setter BasicCryptUtil.jstatic_instance BasicCryptUtil.jset_instance)

(defun BasicCryptUtil.jnew_0 ()
  (let ((this (make-instance 'BasicCryptUtil)))
    (BasicCryptUtil.jinit_0 this)
    this))

(defun BasicCryptUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_XML_START) "<?xml")
  this)

    
(defun BasicCryptUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicCryptUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getDecryptedInputStream_2) (cl-defgeneric jm_getDecryptedInputStream_2 (this p1 p2)))
(cl-defmethod jm_getDecryptedInputStream_2 ((this BasicCryptUtil) l_inputStream l_cryptInterface)
  (let (l_buffer l_ch l_decrypted l_decryptedString l_index)
    (cl-block jreturn
        (setf l_buffer (ByteArrayOutputStream.jnew_0))
        (setf l_ch 0)
        (cl-block jbreak (while t
                (cl-block jcontinue
            (setf l_ch (jm_read_0 l_inputStream))
            (if (= l_ch (JR.i32 (- 1)))
                (progn
                (cl-return-from jbreak)))
            (jm_write_1 l_buffer l_ch))))
        (setf l_decrypted (jm_decrypt_1 l_cryptInterface (jm_toByteArray_0 l_buffer)))
        (setf l_decryptedString (JR.newString l_decrypted))
        (setf l_index (JR.indexOf l_decryptedString (JR.lexicalField this 'f_XML_START)))
        (if (> l_index 0)
            (progn
            (setf l_decryptedString (JR.substring l_decryptedString l_index))))
        (cl-return-from jreturn (ByteArrayInputStream.jnew_1 (jm_getByteArray_1 (JR.lexicalField this 'f_tsUtil) l_decryptedString))))))


(JR.classPackage "BasicCryptUtil" "org.allbinary.init.crypt.jcehelper")

