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

(defclass CellPositionFactory (JObject)
  ((f_logUtil :initform nil)
   (f_NONE :initform nil)
   (f_cellPositionArray :initform nil)
   (f_columns :initform 0)
   (f_rows :initform 0)))

(defvar CellPositionFactory.jcell_SINGLETON :jnone)
(defun CellPositionFactory.jstatic_SINGLETON ()
  (when (eq CellPositionFactory.jcell_SINGLETON :jnone) (setq CellPositionFactory.jcell_SINGLETON nil) (setq CellPositionFactory.jcell_SINGLETON (CellPositionFactory.jnew_0)))
  CellPositionFactory.jcell_SINGLETON)
(defun CellPositionFactory.jset_SINGLETON (value) (setq CellPositionFactory.jcell_SINGLETON value))
(gv-define-simple-setter CellPositionFactory.jstatic_SINGLETON CellPositionFactory.jset_SINGLETON)

    
(defun CellPositionFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CellPositionFactory.jstatic_SINGLETON)))))

    
(defun CellPositionFactory.jnew_0 ()
  (let ((this (make-instance 'CellPositionFactory)))
    (CellPositionFactory.jinit_0 this)
    this))

(defun CellPositionFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NONE) (CellPosition.jnew_4 (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1))))
    (setf (slot-value this 'f_cellPositionArray) (JR.newArray nil 0 0))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this CellPositionFactory) l_columns l_rows)
  (let (l_commonStrings l_stringBuffer l_row l_column)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Init: columns: ")
        (jm_appendint_1 l_stringBuffer l_columns)
        (jm_append_1 l_stringBuffer " rows: ")
        (jm_appendint_1 l_stringBuffer l_rows)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_INIT))
        (setf (JR.lexicalField this 'f_cellPositionArray) (JR.newArray nil l_columns l_rows))
        (setf (JR.lexicalField this 'f_columns) l_columns)
        (setf (JR.lexicalField this 'f_rows) l_rows)
        (progn
            (setf l_column 0)
            (cl-block jbreak (while (< l_column l_columns)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_rows)
                    (cl-block jcontinue
                (jm_createInstance_2 this l_column l_row))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_column (JR.i32 (+ l_column 1)))))))))

    
(unless (fboundp 'jm_getInstanceColRow_2) (cl-defgeneric jm_getInstanceColRow_2 (this p1 p2)))
(cl-defmethod jm_getInstanceColRow_2 ((this CellPositionFactory) l_i_column l_i_row)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (aref (aref (JR.lexicalField this 'f_cellPositionArray) l_i_column) l_i_row))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "columns: ") (jm_getColumns_0 this)) " rows: ") (jm_getRows_0 this)) " col: ") l_i_column) " row: ") l_i_row)) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (JR.lexicalField this 'f_NONE)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createInstance_2) (cl-defgeneric jm_createInstance_2 (this p1 p2)))
(cl-defmethod jm_createInstance_2 ((this CellPositionFactory) l_i_column l_i_row)
  (let (l_cellPositionCanBeNull)
    (cl-block jreturn
        (setf l_cellPositionCanBeNull (aref (aref (JR.lexicalField this 'f_cellPositionArray) l_i_column) l_i_row))
        (if (null l_cellPositionCanBeNull)
            (progn
            (setf l_cellPositionCanBeNull (CellPosition.jnew_4 l_i_column l_i_row (JR.lexicalField this 'f_columns) (JR.lexicalField this 'f_rows)))
            (setf (aref (aref (JR.lexicalField this 'f_cellPositionArray) l_i_column) l_i_row) l_cellPositionCanBeNull)))
        (cl-return-from jreturn l_cellPositionCanBeNull))))

    
(unless (fboundp 'jm_getColumns_0) (cl-defgeneric jm_getColumns_0 (this)))
(cl-defmethod jm_getColumns_0 ((this CellPositionFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columns)))))

    
(unless (fboundp 'jm_getRows_0) (cl-defgeneric jm_getRows_0 (this)))
(cl-defmethod jm_getRows_0 ((this CellPositionFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rows)))))


(JR.classPackage "CellPositionFactory" "org.allbinary.graphics")

