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
;;;; package org.allbinary.graphics

(defclass CellPosition (V)
  ((f_id :initform 0)
   (f_column :initform 0)
   (f_row :initform 0)))

    
(defun CellPosition.jnew_4 (l_column l_row l_columns l_rows)
  (let ((this (make-instance 'CellPosition)))
    (CellPosition.jinit_4 this l_column l_row l_columns l_rows)
    this))

(defun CellPosition.jinit_4 (this l_column l_row l_columns l_rows)
  (JR.superInit "V" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_column) l_column)
        (setf (JR.lexicalField this 'f_row) l_row)
        (setf (JR.lexicalField this 'f_id) (JR.i32 (+ (JR.i32 (* l_row l_columns)) l_column)))))
  this)

    
(unless (fboundp 'jm_getColumn_0) (cl-defgeneric jm_getColumn_0 (this)))
(cl-defmethod jm_getColumn_0 ((this CellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_column)))))

    
(unless (fboundp 'jm_getRow_0) (cl-defgeneric jm_getRow_0 (this)))
(cl-defmethod jm_getRow_0 ((this CellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_row)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CellPosition.jm_toStringColRow_2 (jm_getColumn_0 this) (jm_getRow_0 this))))))

    
(defun CellPosition.jm_toStringCellPosition_1 (l_basicGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CellPosition.jm_toStringColRow_2 (jm_getColumn_0 l_basicGeographicMapCellPosition) (jm_getRow_0 l_basicGeographicMapCellPosition))))))

    
(defun CellPosition.jm_toStringColRow_2 (l_i_column l_i_row)
  (let (l_stringBuffer l_commonSeps)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_PARENTHESIS_OPEN))
        (jm_appendint_1 l_stringBuffer l_i_column)
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA))
        (jm_appendint_1 l_stringBuffer l_i_row)
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_PARENTHESIS_CLOSE))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this CellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))
(JR.inheritStatics "CellPosition" "V")


(JR.classPackage "CellPosition" "org.allbinary.graphics")

