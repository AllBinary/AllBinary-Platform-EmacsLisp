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

(defclass BasicCrypt (JObject)
  ((f_byteUtil :initform nil)
   (f_key :initform nil)))

(JR.registerInterfaces (quote BasicCrypt) (quote (CryptInterface )))

    
(defun BasicCrypt.jnew_1 (l_keyAsString)
  (let ((this (make-instance 'BasicCrypt)))
    (BasicCrypt.jinit_1 this l_keyAsString)
    this))

(defun BasicCrypt.jinit_1 (this l_keyAsString)
    (setf (slot-value this 'f_byteUtil) (ByteUtil.jm_getInstance_0))
    
  (let (l_key l_commonStrings)
    (cl-block jreturn
        (setf l_key (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY))
        (condition-case jcaught (progn
            (setf l_key (jm_getByteArray_1 (TsUtil.jm_getInstance_0) l_keyAsString))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this "AbCrypt(alg,key)" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_key) l_key)))
  this)

    
(unless (fboundp 'jm_encrypt_1) (cl-defgeneric jm_encrypt_1 (this p1)))
(cl-defmethod jm_encrypt_1 ((this BasicCrypt) l_array)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_mutilate_1 this l_array))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "Encrypt Failed" this "encrypt" l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_decrypt_1) (cl-defgeneric jm_decrypt_1 (this p1)))
(cl-defmethod jm_decrypt_1 ((this BasicCrypt) l_array)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_mutilate_1 this l_array))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "decrypt Failed" this "decrypt" l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_mutilate_1) (cl-defgeneric jm_mutilate_1 (this p1)))
(cl-defmethod jm_mutilate_1 ((this BasicCrypt) l_array)
  (let (l_value l_index)
    (cl-block jreturn
        (setf l_value 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_key)))
                (cl-block jcontinue
            (setf l_value (aref (JR.lexicalField this 'f_key) l_index))
            (setf l_array (jm_xor_2 (JR.lexicalField this 'f_byteUtil) l_array l_value)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_array))))
(JR.inheritStatics "BasicCrypt" "CryptInterface")


(JR.classPackage "BasicCrypt" "org.allbinary.logic.system.security.crypt.jcehelper")

