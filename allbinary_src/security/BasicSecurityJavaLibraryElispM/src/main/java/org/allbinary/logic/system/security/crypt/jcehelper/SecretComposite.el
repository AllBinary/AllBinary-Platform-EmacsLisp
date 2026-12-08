;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass SecretComposite (BaseSecretComposite)
  ((f_byteUtil :initform nil)
   (f_cipher :initform nil)
   (f_secretKey :initform nil)
   (f_key :initform nil)))

    
(defun SecretComposite.jnew_3 (l_secretKey l_cipher l_key)
  (let ((this (make-instance 'SecretComposite)))
    (SecretComposite.jinit_3 this l_secretKey l_cipher l_key)
    this))

(defun SecretComposite.jinit_3 (this l_secretKey l_cipher l_key)
  (JR.superInit "BaseSecretComposite" 0 this)
    (setf (slot-value this 'f_byteUtil) (ByteUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_secretKey) l_secretKey)
        (setf (JR.lexicalField this 'f_cipher) l_cipher)
        (setf (JR.lexicalField this 'f_key) l_key)))
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this SecretComposite) l_array)
  (let ()
    (cl-block jreturn
        (setf l_array (jm_mutilate_1 this l_array))
        (jm_init_2 (JR.lexicalField this 'f_cipher) (Cipher.jstatic_ENCRYPT_MODE) (JR.lexicalField this 'f_secretKey))
        (cl-return-from jreturn (jm_doFinal_1 (JR.lexicalField this 'f_cipher) l_array)))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this SecretComposite) l_array)
  (let ()
    (cl-block jreturn
        (jm_init_2 (JR.lexicalField this 'f_cipher) (Cipher.jstatic_DECRYPT_MODE) (JR.lexicalField this 'f_secretKey))
        (cl-return-from jreturn (jm_mutilate_1 this (jm_doFinal_1 (JR.lexicalField this 'f_cipher) l_array))))))

    
(unless (fboundp 'jm_mutilate_1) (cl-defgeneric jm_mutilate_1 (this p1)))
(cl-defmethod jm_mutilate_1 ((this SecretComposite) l_array)
  (let (l_value l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_key)))
                (cl-block jcontinue
            (setf l_value (aref (JR.lexicalField this 'f_key) l_index))
            (if (and (< (JR.i32 l_value) 8) (> (JR.i32 l_value) 0))
                (progn
                (setf l_array (jm_xorByte_2 (JR.lexicalField this 'f_byteUtil) l_array (JR.i32 l_value))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_array))))
(JR.inheritStatics "SecretComposite" "BaseSecretComposite")


(JR.classPackage "SecretComposite" "org.allbinary.logic.system.security.crypt.jcehelper")

