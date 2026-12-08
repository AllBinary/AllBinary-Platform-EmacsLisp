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
;;;; package org.allbinary.data

(defclass CamelCaseUtil (JObject)
  ((f_commonSeps :initform nil)))

(defvar CamelCaseUtil.jcell_instance :jnone)
(defun CamelCaseUtil.jstatic_instance ()
  (when (eq CamelCaseUtil.jcell_instance :jnone) (setq CamelCaseUtil.jcell_instance nil) (setq CamelCaseUtil.jcell_instance (CamelCaseUtil.jnew_0)))
  CamelCaseUtil.jcell_instance)
(defun CamelCaseUtil.jset_instance (value) (setq CamelCaseUtil.jcell_instance value))
(gv-define-simple-setter CamelCaseUtil.jstatic_instance CamelCaseUtil.jset_instance)

(defun CamelCaseUtil.jnew_0 ()
  (let ((this (make-instance 'CamelCaseUtil)))
    (CamelCaseUtil.jinit_0 this)
    this))

(defun CamelCaseUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
  this)

    
(defun CamelCaseUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CamelCaseUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getAsCamelCase_2) (cl-defgeneric jm_getAsCamelCase_2 (this p1 p2)))
(cl-defmethod jm_getAsCamelCase_2 ((this CamelCaseUtil) l_string l_stringBuilder)
  (let (l_stringValidationUtil l_list l_tokenizer l_size l_word l_i)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (jm_delete_2 l_stringBuilder 0 (jm_length_0 l_stringBuilder))
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_tokenizer (Tokenizer.jnew_1 (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)))
        (jm_getTokensFromString_2 l_tokenizer l_string l_list)
        (setf l_size (jm_size_0 l_list))
        (setf l_word nil)
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_word (jm_get_1 l_list l_i))
            (setf l_word (if (jm_isEmpty_1 l_stringValidationUtil l_word) l_word (jm_toString_0 (jm_append_1 (jm_appendchar_1 (StringMaker.jnew_0) (Character.jm_toUpperCase_1 (JR.charAt l_word 0))) (JR.toLowerCase (JR.substring l_word 1))))))
            (jm_append_1 l_stringBuilder l_word))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuilder)))))


(JR.classPackage "CamelCaseUtil" "org.allbinary.data")

