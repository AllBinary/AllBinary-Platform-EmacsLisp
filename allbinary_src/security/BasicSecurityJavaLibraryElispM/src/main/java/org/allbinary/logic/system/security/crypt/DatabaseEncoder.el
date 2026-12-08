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
;;;; package org.allbinary.logic.system.security.crypt

(defclass DatabaseEncoder (JObject)
  ())

    
(defun DatabaseEncoder.jnew_0 ()
  (let ((this (make-instance 'DatabaseEncoder)))
    (DatabaseEncoder.jinit_0 this)
    this))

(defun DatabaseEncoder.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DatabaseEncoder.jm_encode_1 (l_value)
  (let (l_array l_stringBuffer l_index l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_array l_value)
            (setf l_stringBuffer (StringMaker.jnew_0))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_array))
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer (jm_toString_0 (aref l_array l_index)))
                (if (< l_index (JR.i32 (- (length l_array) 1)))
                    (progn
                    (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) "DatabaseEncoder" "decode" l_e)
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun DatabaseEncoder.jm_decode_1 (l_value)
  (let (l_tokenizer l_vector l_size l_decode l_byteOfData l_index l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_tokenizer (Tokenizer.jnew_1 (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)))
            (setf l_vector (jm_getTokensFromString_2 l_tokenizer l_value (BasicArrayListD.jnew_0)))
            (setf l_size (jm_size_0 l_vector))
            (setf l_decode (JR.tagArray "B" (JR.newArray 0 l_size)))
            (setf l_byteOfData nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_byteOfData (aref (slot-value l_vector 'f_objectArray) l_index))
                (setf (aref l_decode l_index) (Byte.jm_parseByte_1 l_byteOfData)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_decode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putSE_4 (slot-value l_commonStrings 'f_EXCEPTION) "DatabaseEncoder" "decode" l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "DatabaseEncoder" "org.allbinary.logic.system.security.crypt")

