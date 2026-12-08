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

(defclass HtmlRow (HtmlTag)
  ((f_END :initform nil)
   (f_START :initform nil)
   (f_ENDTAG :initform nil)
   (f_numberOfColumns :initform 0)
   (f_before :initform nil)
   (f_after :initform nil)
   (f_htmlCellsVector :initform nil)))

    
(defun HtmlRow.jnew_2 (l_before l_after)
  (let ((this (make-instance 'HtmlRow)))
    (HtmlRow.jinit_2 this l_before l_after)
    this))

(defun HtmlRow.jinit_2 (this l_before l_after)
  (JR.superInit "HtmlTag" 0 this)
    (setf (slot-value this 'f_END) ">")
    (setf (slot-value this 'f_START) "<tr ")
    (setf (slot-value this 'f_ENDTAG) "</tr>")
    (setf (slot-value this 'f_numberOfColumns) 0)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_before) (JR.newString l_before))
        (setf (JR.lexicalField this 'f_after) (JR.newString l_after))
        (setf (JR.lexicalField this 'f_htmlCellsVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_addCell_1) (cl-defgeneric jm_addCell_1 (this p1)))
(cl-defmethod jm_addCell_1 ((this HtmlRow) l_htmlCell)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_htmlCellsVector) l_htmlCell)
        (setf (JR.lexicalField this 'f_numberOfColumns) (JR.i32 (+ (JR.lexicalField this 'f_numberOfColumns) 1))))))

    
(unless (fboundp 'jm_getNumberOfColumns_0) (cl-defgeneric jm_getNumberOfColumns_0 (this)))
(cl-defmethod jm_getNumberOfColumns_0 ((this HtmlRow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_numberOfColumns)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HtmlRow))
  (let (l_stringUtil l_result l_attributeKeys l_attributeSize l_cellSize l_key l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_result (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_attributeKeys (jm_toArray_0 (jm_keySet_0 (JR.lexicalField this 'f_otherAttributes))))
        (setf l_attributeSize (length l_attributeKeys))
        (setf l_cellSize (jm_size_0 (JR.lexicalField this 'f_htmlCellsVector)))
        (setf l_result (JR.lexicalField this 'f_before))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_START))))
        (setf l_result (JR.concat l_result (JR.str " ")))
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
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_cellSize)
                (cl-block jcontinue
            (setf l_result (JR.concat l_result (JR.str (JR.toString (jm_get_1 (JR.lexicalField this 'f_htmlCellsVector) l_i)))))
            (setf l_result (JR.concat l_result (JR.str " "))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_ENDTAG))))
        (setf l_result (JR.concat l_result (JR.str (JR.lexicalField this 'f_after))))
        (cl-return-from jreturn l_result))))
(JR.inheritStatics "HtmlRow" "HtmlTag")


(JR.classPackage "HtmlRow" "org.allbinary.logic.visual.dhtml.html.table")

