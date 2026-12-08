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
;;;; package org.allbinary.logic.visual.dhtml.html.select

(defclass HtmlSelect (HtmlTag)
  ((f_END :initform nil)
   (f_STARTSELECT :initform nil)
   (f_ENDSELECT :initform nil)
   (f_SIZE :initform nil)
   (f_NAME :initform nil)
   (f_STARTOPTION :initform nil)
   (f_SELETED :initform nil)
   (f_ENDOPTION :initform nil)
   (f_before :initform nil)
   (f_name :initform nil)
   (f_after :initform nil)
   (f_size :initform nil)
   (f_selected :initform nil)
   (f_options :initform nil)
   (f_multiple :initform nil)
   (f_isMultipleSelect :initform nil)))

    
(defun HtmlSelect.jnew_4 (l_before l_size l_name l_after)
  (let ((this (make-instance 'HtmlSelect)))
    (HtmlSelect.jinit_4 this l_before l_size l_name l_after)
    this))

(defun HtmlSelect.jinit_4 (this l_before l_size l_name l_after)
  (JR.superInit "HtmlTag" 0 this)
    (setf (slot-value this 'f_END) ">")
    (setf (slot-value this 'f_STARTSELECT) "<SELECT ")
    (setf (slot-value this 'f_ENDSELECT) "</SELECT>")
    (setf (slot-value this 'f_SIZE) (JR.unescape "SIZE=\\\""))
    (setf (slot-value this 'f_NAME) (JR.unescape "NAME=\\\""))
    (setf (slot-value this 'f_STARTOPTION) "<OPTION")
    (setf (slot-value this 'f_SELETED) "SELECTED")
    (setf (slot-value this 'f_ENDOPTION) "</OPTION>")
    
    
    
    
    
    
    (setf (slot-value this 'f_multiple) "multiple")
    (setf (slot-value this 'f_isMultipleSelect) nil)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_before) l_before)
        (setf (JR.lexicalField this 'f_size) l_size)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_after) l_after)
        (setf (JR.lexicalField this 'f_options) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_addOption_1) (cl-defgeneric jm_addOption_1 (this p1)))
(cl-defmethod jm_addOption_1 ((this HtmlSelect) l_key)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_options) l_key))))

    
(unless (fboundp 'jm_addOptions_1) (cl-defgeneric jm_addOptions_1 (this p1)))
(cl-defmethod jm_addOptions_1 ((this HtmlSelect) l_fileName)
  (let (l_lineReader l_option)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_lineReader (LineReader.jnew_1 l_fileName))
            (cl-block jbreak (while (jm_hasNext_0 l_lineReader)
                    (cl-block jcontinue
                (setf l_option (jm_next_0 l_lineReader))
                (jm_addOption_1 this l_option))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_addOption_1 this "Error"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setSelected_1) (cl-defgeneric jm_setSelected_1 (this p1)))
(cl-defmethod jm_setSelected_1 ((this HtmlSelect) l_selected)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selected) l_selected))))

    
(unless (fboundp 'jm_isMultiple_0) (cl-defgeneric jm_isMultiple_0 (this)))
(cl-defmethod jm_isMultiple_0 ((this HtmlSelect))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isMultipleSelect)))))

    
(unless (fboundp 'jm_setMultiple_1) (cl-defgeneric jm_setMultiple_1 (this p1)))
(cl-defmethod jm_setMultiple_1 ((this HtmlSelect) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isMultipleSelect) l_value))))

    
(unless (fboundp 'jm_getOptions_0) (cl-defgeneric jm_getOptions_0 (this)))
(cl-defmethod jm_getOptions_0 ((this HtmlSelect))
  (let (l_stringUtil l_result l_optionsArray l_optionsSize l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_result (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_optionsArray (jm_toArray_0 (JR.lexicalField this 'f_options)))
        (setf l_optionsSize (length l_optionsArray))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_optionsSize)
                (cl-block jcontinue
            (setf l_value (aref l_optionsArray l_i))
            (if (and (not (null l_value)) (/= (JR.compareTo l_value (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_STARTOPTION))))
                (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_END))))
                (setf l_result (JR.concat l_result (JR.str l_value)))
                (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_ENDOPTION)))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HtmlSelect))
  (let (l_stringUtil l_result l_attributeKeys l_attributeSize l_key l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_result (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_attributeKeys (jm_toArray_0 (jm_keySet_0 (JR.lexicalField this 'f_otherAttributes))))
        (setf l_attributeSize (length l_attributeKeys))
        (setf l_result (JR.lexicalField this 'f_before))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_STARTSELECT))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_NAME))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_name))))
        (setf l_result (JR.concat l_result (JR.str (JR.unescape "\\\" "))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_SIZE))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_size))))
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
        (if (jm_isMultiple_0 this)
            (progn
            (setf l_result (JR.concat l_result (JR.str (JR.concat (JR.concat " " (JR.lexicalField this 'f_multiple)) " "))))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_END))))
        (setf l_result (JR.concat l_result (JR.str (jm_getOptions_0 this))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_ENDSELECT))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_after))))
        (cl-return-from jreturn l_result))))
(JR.inheritStatics "HtmlSelect" "HtmlTag")


(JR.classPackage "HtmlSelect" "org.allbinary.logic.visual.dhtml.html.select")

