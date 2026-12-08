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

(defclass AbBasicCrypt (JObject)
  ((f_cipher :initform nil)
   (f_secretKey :initform nil)
   (f_algorithm :initform nil)
   (f_key :initform nil)))

(JR.registerInterfaces (quote AbBasicCrypt) (quote (CryptInterface )))

    
(defun AbBasicCrypt.jnew_2 (l_algorithm l_key)
  (let ((this (make-instance 'AbBasicCrypt)))
    (AbBasicCrypt.jinit_2 this l_algorithm l_key)
    this))

(defun AbBasicCrypt.jinit_2 (this l_algorithm l_key)
    
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_algorithm) l_algorithm)
            (setf (JR.lexicalField this 'f_key) (JR.getBytes l_key))
            (jm_init_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this "AbCrypt(alg,key)" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AbBasicCrypt))
  (let (l_sunJce l_keySpec l_keyFactory l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_sunJce (SunJCE.jnew_0))
            (Security.jm_addProvider_1 l_sunJce)
            (setf l_keySpec (jm_getInstance_2 (KeySpecFactory.jm_getInstance_0) (JR.lexicalField this 'f_algorithm) (JR.lexicalField this 'f_key)))
            (setf l_keyFactory (SecretKeyFactory.jm_getInstance_1 (JR.lexicalField this 'f_algorithm)))
            (setf (JR.lexicalField this 'f_secretKey) (jm_generateSecret_1 l_keyFactory l_keySpec))
            (setf (JR.lexicalField this 'f_cipher) (Cipher.jm_getInstance_1 (JR.lexicalField this 'f_algorithm)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 "init Failed" this (slot-value l_commonStrings 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this AbBasicCrypt) l_array)
  (let (l_ivArray l_encrypted l_result l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_init_2 (JR.lexicalField this 'f_cipher) (Cipher.jstatic_ENCRYPT_MODE) (JR.lexicalField this 'f_secretKey))
            (setf l_ivArray (jm_getEncoded_0 (JR.lexicalField this 'f_secretKey)))
            (setf l_encrypted (jm_doFinal_1 (JR.lexicalField this 'f_cipher) l_array))
            (setf l_result (JR.tagArray "B" (JR.newArray 0 (JR.i32 (+ (length l_ivArray) (length l_encrypted))))))
            (PreLogUtil.jm_put_3 (JR.concat "ivArray Length: " (JR.str (length l_ivArray))) this "encrypt")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_ivArray))
                    (cl-block jcontinue
                (setf (aref l_result l_index) (aref l_ivArray l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_encrypted))
                    (cl-block jcontinue
                (setf (aref l_result (JR.i32 (+ l_index (length l_ivArray)))) (aref l_encrypted l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "Encrypt Failed" this "encrypt" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this AbBasicCrypt) l_array)
  (let (l_ivArray l_index l_result l_decrypted)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_init_2 (JR.lexicalField this 'f_cipher) (Cipher.jstatic_DECRYPT_MODE) (JR.lexicalField this 'f_secretKey))
            (setf l_ivArray (JR.tagArray "B" (JR.newArray 0 8)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index 8)
                    (cl-block jcontinue
                (setf (aref l_ivArray l_index) (aref l_array l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (PreLogUtil.jm_put_3 (JR.concat "ivArray Length: " (JR.str (length l_ivArray))) this "encrypt")
            (setf l_result (JR.tagArray "B" (JR.newArray 0 (JR.i32 (- (length l_array) (length l_ivArray))))))
            (progn
                (setf l_index (length l_ivArray))
                (cl-block jbreak (while (< l_index (length l_array))
                    (cl-block jcontinue
                (setf (aref l_result (JR.i32 (- l_index (length l_ivArray)))) (aref l_array l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_decrypted (jm_doFinal_1 (JR.lexicalField this 'f_cipher) l_result))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "decrypt Failed" this "decrypt" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbBasicCrypt" "CryptInterface")


(JR.classPackage "AbBasicCrypt" "org.allbinary.logic.system.security.crypt.jcehelper")

