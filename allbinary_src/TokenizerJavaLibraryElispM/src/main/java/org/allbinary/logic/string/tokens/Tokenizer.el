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
;;;; package org.allbinary.logic.string.tokens

(defclass Tokenizer (JObject)
  ((f_sep :initform nil)
   (f_endSep :initform nil)))

    
(defun Tokenizer.jnew_1 (l_sep)
  (let ((this (make-instance 'Tokenizer)))
    (Tokenizer.jinit_1 this l_sep)
    this))

(defun Tokenizer.jinit_1 (this l_sep)
    
    (setf (slot-value this 'f_endSep) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (if (= (jm_compareTo_2 (TsUtil.jm_getInstance_0) l_sep (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0)
            (progn
            (JR.throw (JR.newException "Exception" "Sep provided is not valid"))))
        (setf (JR.lexicalField this 'f_sep) l_sep)))
  this)

    
(unless (fboundp 'jm_setSep_1) (cl-defgeneric jm_setSep_1 (this p1)))
(cl-defmethod jm_setSep_1 ((this Tokenizer) l_sep)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sep) l_sep))))

    
(unless (fboundp 'jm_setEndSep_1) (cl-defgeneric jm_setEndSep_1 (this p1)))
(cl-defmethod jm_setEndSep_1 ((this Tokenizer) l_endSep)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_endSep) l_endSep))))

    
(unless (fboundp 'jm_getInsideSep_1) (cl-defgeneric jm_getInsideSep_1 (this p1)))
(cl-defmethod jm_getInsideSep_1 ((this Tokenizer) l_string)
  (let (l_tokenList l_index l_size l_end)
    (cl-block jreturn
        (setf l_tokenList (BasicArrayListD.jnew_0))
        (setf l_index 0)
        (setf l_size (length l_string))
        (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_index (JR.indexOf l_string (JR.lexicalField this 'f_sep) l_index))
            (if (/= l_index (JR.i32 (- 1)))
                (progn
                (setf l_end (JR.indexOf l_string (JR.lexicalField this 'f_endSep) (JR.i32 (+ l_index (length (JR.lexicalField this 'f_sep))))))
                (if (/= l_end (JR.i32 (- 1)))
                    (progn
                    (jm_add_1 l_tokenList (JR.substring l_string (JR.i32 (+ l_index (length (JR.lexicalField this 'f_sep)))) (JR.i32 (- l_end (JR.i32 (- (length (JR.lexicalField this 'f_endSep)) 1))))))
                    (setf l_index (JR.i32 (+ l_end (length (JR.lexicalField this 'f_endSep))))))
                    (progn
                    nil)))
                (progn
                (cl-return-from jbreak))))))
        (cl-return-from jreturn l_tokenList))))

    
(unless (fboundp 'jm_getTokensFromString_2) (cl-defgeneric jm_getTokensFromString_2 (this p1 p2)))
(cl-defmethod jm_getTokensFromString_2 ((this Tokenizer) l_string l_tokenVector)
  (let (l_index l_end)
    (cl-block jreturn
        (setf l_index 0)
        (setf l_end 0)
        (cl-block jbreak (while (< l_index (length l_string))
                (cl-block jcontinue
            (setf l_end (JR.indexOf l_string (JR.lexicalField this 'f_sep) l_index))
            (if (/= l_end (JR.i32 (- 1)))
                (progn
                (jm_add_1 l_tokenVector (JR.substring l_string l_index l_end))
                (setf l_index (JR.i32 (+ l_end (length (JR.lexicalField this 'f_sep))))))
                (progn
                (jm_add_1 l_tokenVector (JR.substring l_string l_index (length l_string)))
                (cl-return-from jbreak))))))
        (cl-return-from jreturn l_tokenVector))))

    
(unless (fboundp 'jm_getTokens_1) (cl-defgeneric jm_getTokens_1 (this p1)))
(cl-defmethod jm_getTokens_1 ((this Tokenizer) l_stringVector)
  (let (l_tokenHashtable l_string l_end l_size l_index)
    (cl-block jreturn
        (setf l_tokenHashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (setf l_string (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf l_end 0)
        (setf l_size (jm_size_0 l_stringVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_string (aref (slot-value l_stringVector 'f_objectArray) l_index))
            (setf l_end (JR.indexOf l_string (JR.lexicalField this 'f_sep)))
            (if (>= l_end 0)
                (progn
                (jm_put_2 l_tokenHashtable (JR.substring l_string 0 l_end) (JR.substring l_string (JR.i32 (+ l_end 1)) (length l_string))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_tokenHashtable))))


(JR.classPackage "Tokenizer" "org.allbinary.logic.string.tokens")

