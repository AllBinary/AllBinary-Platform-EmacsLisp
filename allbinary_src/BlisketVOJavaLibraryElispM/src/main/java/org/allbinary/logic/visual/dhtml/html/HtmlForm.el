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
;;;; package org.allbinary.logic.visual.dhtml.html

(defclass HtmlForm (JObject)
  ((f_FORMBEGIN :initform nil)
   (f_END :initform nil)
   (f_FORMEND :initform nil)
   (f_ACTION :initform nil)
   (f_GET :initform nil)
   (f_POST :initform nil)
   (f_METHODS :initform nil)
   (f_METHOD :initform nil)
   (f_method :initform nil)
   (f_action :initform nil)
   (f_inputs :initform nil)))

    
(defun HtmlForm.jnew_1 (l_action)
  (let ((this (make-instance 'HtmlForm)))
    (HtmlForm.jinit_1 this l_action)
    this))

(defun HtmlForm.jinit_1 (this l_action)
    (setf (slot-value this 'f_FORMBEGIN) "<form ")
    (setf (slot-value this 'f_END) ">")
    (setf (slot-value this 'f_FORMEND) "</form>")
    (setf (slot-value this 'f_ACTION) (JR.unescape "ACTION=\\\""))
    (setf (slot-value this 'f_GET) (JR.unescape "GET\\\""))
    (setf (slot-value this 'f_POST) (JR.unescape "POST\\\""))
    (setf (slot-value this 'f_METHODS) (vector (JR.lexicalField this 'f_GET) (JR.lexicalField this 'f_POST)))
    (setf (slot-value this 'f_METHOD) (JR.unescape "METHOD=\\\""))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_action) l_action)
        (setf (JR.lexicalField this 'f_inputs) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_setPost_0) (cl-defgeneric jm_setPost_0 (this)))
(cl-defmethod jm_setPost_0 ((this HtmlForm))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_method) (JR.lexicalField this 'f_POST)))))

    
(unless (fboundp 'jm_setGet_0) (cl-defgeneric jm_setGet_0 (this)))
(cl-defmethod jm_setGet_0 ((this HtmlForm))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_method) (JR.lexicalField this 'f_GET)))))

    
(unless (fboundp 'jm_addInput_1) (cl-defgeneric jm_addInput_1 (this p1)))
(cl-defmethod jm_addInput_1 ((this HtmlForm) l_htmlInput)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_inputs) l_htmlInput))))

    
(unless (fboundp 'jm_addTable_1) (cl-defgeneric jm_addTable_1 (this p1)))
(cl-defmethod jm_addTable_1 ((this HtmlForm) l_htmlTable)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_inputs) l_htmlTable))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HtmlForm))
  (let (l_stringUtil l_result l_inputArray l_inputSize l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_result (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_inputArray (jm_toArray_0 (JR.lexicalField this 'f_inputs)))
        (setf l_inputSize (length l_inputArray))
        (setf l_result (JR.lexicalField this 'f_FORMBEGIN))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_METHOD))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_method))))
        (setf l_result (JR.concat l_result (JR.str (JR.unescape "\\\" "))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_ACTION))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_action))))
        (setf l_result (JR.concat l_result (JR.str (JR.unescape "\\\" "))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_END))))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_inputSize)
                (cl-block jcontinue
            (setf l_result (JR.concat l_result (JR.str (JR.toString (aref l_inputArray l_i)))))
            (setf l_result (JR.concat l_result (JR.str " "))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_FORMEND))))
        (cl-return-from jreturn l_result))))


(JR.classPackage "HtmlForm" "org.allbinary.logic.visual.dhtml.html")

