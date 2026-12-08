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
;;;; package org.allbinary.logic.visual.dhtml.html.input

(defclass HtmlInput (HtmlTag)
  ((f_END :initform nil)
   (f_STARTINPUT :initform nil)
   (f_ENDINPUT :initform nil)
   (f_TYPE :initform nil)
   (f_NAME :initform nil)
   (f_before :initform nil)
   (f_type :initform nil)
   (f_name :initform nil)
   (f_after :initform nil)))

    
(defun HtmlInput.jnew_4 (l_before l_type l_name l_after)
  (let ((this (make-instance 'HtmlInput)))
    (HtmlInput.jinit_4 this l_before l_type l_name l_after)
    this))

(defun HtmlInput.jinit_4 (this l_before l_type l_name l_after)
  (JR.superInit "HtmlTag" 0 this)
    (setf (slot-value this 'f_END) ">")
    (setf (slot-value this 'f_STARTINPUT) "<INPUT ")
    (setf (slot-value this 'f_ENDINPUT) "</INPUT>")
    (setf (slot-value this 'f_TYPE) (JR.unescape "TYPE=\\\""))
    (setf (slot-value this 'f_NAME) (JR.unescape "NAME=\\\""))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_before) l_before)
        (setf (JR.lexicalField this 'f_type) l_type)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_after) l_after)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HtmlInput))
  (let (l_stringUtil l_result l_attributeKeys l_attributeSize l_key l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_result (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_attributeKeys (jm_toArray_0 (jm_keySet_0 (JR.lexicalField this 'f_otherAttributes))))
        (setf l_attributeSize (length l_attributeKeys))
        (setf l_result (JR.lexicalField this 'f_before))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_STARTINPUT))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_TYPE))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_type))))
        (setf l_result (JR.concat l_result (JR.str (JR.unescape "\\\" "))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_NAME))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_name))))
        (setf l_result (JR.concat l_result (JR.str (JR.unescape "\\\" "))))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_attributeSize)
                (cl-block jcontinue
            (setf l_key (aref l_attributeKeys l_i))
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_otherAttributes) l_key))
            (if (and (not (null l_value)) (/= (JR.compareTo l_value (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_result (JR.concat l_result (JR.str l_key)))
                (setf l_result (JR.concat l_result (JR.str (JR.unescape "=\\\""))))
                (setf l_result (JR.concat l_result (JR.str l_value)))
                (setf l_result (JR.concat l_result (JR.str (JR.unescape "\\\" ")))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_END))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_ENDINPUT))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_after))))
        (cl-return-from jreturn l_result))))
(JR.inheritStatics "HtmlInput" "HtmlTag")


(JR.classPackage "HtmlInput" "org.allbinary.logic.visual.dhtml.html.input")

