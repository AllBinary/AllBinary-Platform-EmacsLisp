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
;;;; package org.allbinary.logic.visual.dhtml.html.table

(defclass HtmlTable (HtmlTag)
  ((f_END :initform nil)
   (f_START :initform nil)
   (f_ENDTAG :initform nil)
   (f_CLASS :initform nil)
   (f_DIRECTION :initform nil)
   (f_ID :initform nil)
   (f_LANG :initform nil)
   (f_UNITS :initform nil)
   (f_BORDER :initform nil)
   (f_CELLPADDING :initform nil)
   (f_CELLSPACING :initform nil)
   (f_COLS :initform nil)
   (f_FLOAT :initform nil)
   (f_FRAME :initform nil)
   (f_RULES :initform nil)
   (f_STYLE :initform nil)
   (f_BORDERCOLLAPSE :initform nil)
   (f_numberOfColumns :initform 0)
   (f_before :initform nil)
   (f_border :initform nil)
   (f_cellpadding :initform nil)
   (f_cellspacing :initform nil)
   (f_style :initform nil)
   (f_name :initform nil)
   (f_after :initform nil)
   (f_htmlRowsVector :initform nil)))

    
(defun HtmlTable.jnew_4 (l_before l_cellpadding l_cellspacing l_after)
  (let ((this (make-instance 'HtmlTable)))
    (HtmlTable.jinit_4 this l_before l_cellpadding l_cellspacing l_after)
    this))

(defun HtmlTable.jinit_4 (this l_before l_cellpadding l_cellspacing l_after)
  (JR.superInit "HtmlTag" 0 this)
    (setf (slot-value this 'f_END) ">")
    (setf (slot-value this 'f_START) "<table ")
    (setf (slot-value this 'f_ENDTAG) "</table>")
    (setf (slot-value this 'f_CLASS) "class")
    (setf (slot-value this 'f_DIRECTION) "dir")
    (setf (slot-value this 'f_ID) "id")
    (setf (slot-value this 'f_LANG) "lang")
    (setf (slot-value this 'f_UNITS) "units")
    (setf (slot-value this 'f_BORDER) "border")
    (setf (slot-value this 'f_CELLPADDING) "cellpadding")
    (setf (slot-value this 'f_CELLSPACING) "cellspacing")
    (setf (slot-value this 'f_COLS) "cols")
    (setf (slot-value this 'f_FLOAT) "float")
    (setf (slot-value this 'f_FRAME) "frame")
    (setf (slot-value this 'f_RULES) "rules")
    (setf (slot-value this 'f_STYLE) "style")
    (setf (slot-value this 'f_BORDERCOLLAPSE) "border-collapse: collapse")
    (setf (slot-value this 'f_numberOfColumns) 0)
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_before) l_before)
        (setf (JR.lexicalField this 'f_cellpadding) l_cellpadding)
        (setf (JR.lexicalField this 'f_cellspacing) l_cellspacing)
        (setf (JR.lexicalField this 'f_after) l_after)
        (setf (JR.lexicalField this 'f_htmlRowsVector) (BasicArrayListD.jnew_0))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_BORDER) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_CELLPADDING) (JR.lexicalField this 'f_cellpadding))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_CELLSPACING) (JR.lexicalField this 'f_cellspacing))
        (jm_addAttribute_2 this (JR.lexicalField this 'f_STYLE) (JR.lexicalField this 'f_BORDERCOLLAPSE))))
  this)

    
(unless (fboundp 'jm_addRow_1) (cl-defgeneric jm_addRow_1 (this p1)))
(cl-defmethod jm_addRow_1 ((this HtmlTable) l_htmlRow)
  (let ()
    (cl-block jreturn
        (if (< (JR.lexicalField this 'f_numberOfColumns) (jm_getNumberOfColumns_0 l_htmlRow))
            (progn
            (setf (JR.lexicalField this 'f_numberOfColumns) (jm_getNumberOfColumns_0 l_htmlRow))))
        (jm_add_1 (JR.lexicalField this 'f_htmlRowsVector) l_htmlRow))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HtmlTable))
  (let (l_stringUtil l_result l_attributeKeys l_key l_value l_i l_size)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_result (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_attributeKeys (jm_toArray_0 (jm_keySet_0 (JR.lexicalField this 'f_otherAttributes))))
        (setf l_result (JR.lexicalField this 'f_before))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_START))))
        (setf l_result (JR.concat l_result (JR.str " ")))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_attributeKeys))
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
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_htmlRowsVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_result (JR.concat l_result (JR.str (JR.toString (jm_get_1 (JR.lexicalField this 'f_htmlRowsVector) l_i)))))
            (setf l_result (JR.concat l_result (JR.str " "))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_ENDTAG))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_after))))
        (cl-return-from jreturn l_result))))
(JR.inheritStatics "HtmlTable" "HtmlTag")


(JR.classPackage "HtmlTable" "org.allbinary.logic.visual.dhtml.html.table")

