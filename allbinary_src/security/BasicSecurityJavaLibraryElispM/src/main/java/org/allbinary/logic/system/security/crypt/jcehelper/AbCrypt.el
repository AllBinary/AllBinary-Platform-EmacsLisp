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
;;;; package org.allbinary.logic.system.security.crypt.jcehelper

(defclass AbCrypt (JObject)
  ((f_tsUtil :initform nil)
   (f_secretComposite :initform nil)
   (f_algorithm :initform nil)))

(JR.registerInterfaces (quote AbCrypt) (quote (CryptInterface )))

    
(defun AbCrypt.jnew_1 (l_algorithm)
  (let ((this (make-instance 'AbCrypt)))
    (AbCrypt.jinit_1 this l_algorithm)
    this))

(defun AbCrypt.jinit_1 (this l_algorithm)
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_secretComposite) (BaseSecretComposite.jstatic_NULL_SECRET_COMPOSITE))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_algorithm) l_algorithm)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this AbCrypt) l_keyAsString)
  (let (l_commonStrings l_key l_keySpec l_keyFactory l_secretKey l_cipher)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (condition-case jcaught (progn
                (Security.jm_addProvider_1 (BouncyCastleProvider.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_key (jm_getByteArray_1 (JR.lexicalField this 'f_tsUtil) l_keyAsString))
            (setf l_keySpec (jm_getInstance_2 (KeySpecFactory.jm_getInstance_0) (JR.lexicalField this 'f_algorithm) l_key))
            (setf l_keyFactory (SecretKeyFactory.jm_getInstance_1 (JR.lexicalField this 'f_algorithm)))
            (setf l_secretKey (jm_generateSecret_1 l_keyFactory l_keySpec))
            (setf l_cipher (Cipher.jm_getInstance_1 (JR.lexicalField this 'f_algorithm)))
            (setf (JR.lexicalField this 'f_secretComposite) (SecretComposite.jnew_3 l_secretKey l_cipher l_key))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "init Failed" this (slot-value l_commonStrings 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this AbCrypt) l_array)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_encrypt_1 (JR.lexicalField this 'f_secretComposite) l_array))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "Encrypt Failed" this "encrypt" l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this AbCrypt) l_array)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_decrypt_1 (JR.lexicalField this 'f_secretComposite) l_array))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "decrypt Failed" this "decrypt" l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbCrypt" "CryptInterface")


(JR.classPackage "AbCrypt" "org.allbinary.logic.system.security.crypt.jcehelper")

