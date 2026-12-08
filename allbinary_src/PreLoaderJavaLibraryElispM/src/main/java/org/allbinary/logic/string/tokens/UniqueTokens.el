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

(defclass UniqueTokens (JObject)
  ((f_specialCharacters :initform nil)))

    
(defun UniqueTokens.jnew_0 ()
  (let ((this (make-instance 'UniqueTokens)))
    (UniqueTokens.jinit_0 this)
    this))

(defun UniqueTokens.jinit_0 (this)
    (setf (slot-value this 'f_specialCharacters) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "!")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "@")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_POUND))
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "$")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "%")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "^")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) (slot-value (CommonSeps.jm_getInstance_0) 'f_AMPERSAND))
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_STAR))
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "(")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) ")")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "-")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "_")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "+")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "=")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) (JR.unescape "\\\\"))
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "|")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) ",")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "<")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) ">")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "?")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "/")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "~")
        (jm_add_1 (JR.lexicalField this 'f_specialCharacters) "`")))
  this)

    
(unless (fboundp 'jm_getWhithoutDashesAndSkipNumberOnlyTokens_1) (cl-defgeneric jm_getWhithoutDashesAndSkipNumberOnlyTokens_1 (this p1)))
(cl-defmethod jm_getWhithoutDashesAndSkipNumberOnlyTokens_1 ((this UniqueTokens) l_stringVector)
  (let (l_hashSet l_index l_commonSeps l_keywords l_tokenizer l_keywordVector l_cleanString l_spaceTokenizer l_subKeywordVector l_subCleanString l_spaceIndex l_forIndex)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_hashSet (HashSet.jnew_0))
            (setf l_index 0)
            (setf l_commonSeps (CommonSeps.jm_getInstance_0))
            (cl-block jbreak (while (< l_index (jm_size_0 l_stringVector))
                    (cl-block jcontinue
                (setf l_keywords (jm_get_1 l_stringVector l_index))
                (setf l_tokenizer (Tokenizer.jnew_1 (slot-value l_commonSeps 'f_COMMA)))
                (setf l_keywordVector (jm_getTokensFromString_2 l_tokenizer l_keywords (BasicArrayListD.jnew_0)))
                (progn
                    (setf l_forIndex 0)
                    (cl-block jbreak (while (< l_forIndex (jm_size_0 l_keywordVector))
                        (cl-block jcontinue
                    (setf l_cleanString (jm_get_1 l_keywordVector l_forIndex))
                    (setf l_cleanString (JR.trim l_cleanString))
                    (if (/= (JR.indexOf l_cleanString ?\-) (JR.i32 (- 1)))
                        (progn
                        (setf l_cleanString (jm_all_1 (Replace.jnew_2 "-" (slot-value l_commonSeps 'f_SPACE)) l_cleanString))))
                    (jm_add_1 l_hashSet l_cleanString)
                    (if (/= (JR.indexOf l_cleanString 32) (JR.i32 (- 1)))
                        (progn
                        (setf l_spaceTokenizer (Tokenizer.jnew_1 (slot-value l_commonSeps 'f_SPACE)))
                        (setf l_subKeywordVector (jm_getTokensFromString_2 l_spaceTokenizer l_cleanString (BasicArrayListD.jnew_0)))
                        (progn
                            (setf l_spaceIndex 0)
                            (cl-block jbreak (while (< l_spaceIndex (jm_size_0 l_subKeywordVector))
                                (cl-block jcontinue
                            (setf l_subCleanString (jm_get_1 l_subKeywordVector l_spaceIndex))
                            (if (and (not (jm_isSpecialCharacter_1 this l_subCleanString)) (not (jm_numberOnly_1 this l_subCleanString)))
                                (progn
                                (jm_add_1 l_hashSet l_subCleanString))))
                                (setf l_spaceIndex (JR.i32 (+ l_spaceIndex 1)))))))))
                        (setf l_forIndex (JR.i32 (+ l_forIndex 1))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_hashSet)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_numberOnly_1) (cl-defgeneric jm_numberOnly_1 (this p1)))
(cl-defmethod jm_numberOnly_1 ((this UniqueTokens) l_subCleaningString)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (Integer.jm_parseInt_1 l_subCleaningString)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isSpecialCharacter_1) (cl-defgeneric jm_isSpecialCharacter_1 (this p1)))
(cl-defmethod jm_isSpecialCharacter_1 ((this UniqueTokens) l_subCleaningString)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_specialCharacters)))
                (cl-block jcontinue
            (if (= (JR.compareTo l_subCleaningString (jm_get_1 (JR.lexicalField this 'f_specialCharacters) l_index)) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))


(JR.classPackage "UniqueTokens" "org.allbinary.logic.string.tokens")

