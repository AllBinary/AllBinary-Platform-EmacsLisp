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
;;;; package org.allbinary.logic.string

(defclass SpecialCharacterUtil (JObject)
  ())

(defun SpecialCharacterUtil.jnew_0 ()
  (let ((this (make-instance 'SpecialCharacterUtil)))
    (SpecialCharacterUtil.jinit_0 this)
    this))

(defun SpecialCharacterUtil.jinit_0 (this)
  this)

    
(defun SpecialCharacterUtil.jm_getHashMap_0 ()
  (let (l_commonSeps l_commonPhoneStrings l_stringUtil l_hashMap)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap "!" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "@" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonPhoneStrings 'f_POUND) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "$" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "%" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "^" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonSeps 'f_AMPERSAND) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonPhoneStrings 'f_STAR) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonSeps 'f_PARENTHESIS_OPEN) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonSeps 'f_PARENTHESIS_CLOSE) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonSeps 'f_DASH) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonSeps 'f_UNDERSCORE) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value (MathData.jm_getInstance_0) 'f_PLUS) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value l_commonSeps 'f_EQUALS) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (JR.unescape "\\\\") (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "|" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "," (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "<" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap ">" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "?" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "~" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap "`" (slot-value l_stringUtil 'f_EMPTY_STRING))
        (cl-return-from jreturn l_hashMap))))


(JR.classPackage "SpecialCharacterUtil" "org.allbinary.logic.string")

