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
;;;; package org.allbinary.media.graphics.geography.map

(defclass BasicGeographicMapCellPositionFactory (JObject)
  ((f_logUtil :initform nil)
   (f_geographicMapCellPositionArray :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_geographicMapCellPositionFactoryInterface :initform nil)
   (f_columns :initform 0)
   (f_rows :initform 0)
   (f_tiledLayer :initform nil)))

    
(defun BasicGeographicMapCellPositionFactory.jnew_1 (l_geographicMapInterface)
  (let ((this (make-instance 'BasicGeographicMapCellPositionFactory)))
    (BasicGeographicMapCellPositionFactory.jinit_1 this l_geographicMapInterface)
    this))

(defun BasicGeographicMapCellPositionFactory.jinit_1 (this l_geographicMapInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapInterface) l_geographicMapInterface)
        (setf (JR.lexicalField this 'f_geographicMapCellPositionFactoryInterface) (jm_getGeographicMapCellPositionFactoryInterface_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf (JR.lexicalField this 'f_tiledLayer) (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf (JR.lexicalField this 'f_columns) (jm_getColumns_0 (JR.lexicalField this 'f_tiledLayer)))
        (setf (JR.lexicalField this 'f_rows) (jm_getRows_0 (JR.lexicalField this 'f_tiledLayer)))
        (setf (JR.lexicalField this 'f_geographicMapCellPositionArray) (JR.newArray nil (JR.lexicalField this 'f_rows) (JR.lexicalField this 'f_columns)))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BasicGeographicMapCellPositionFactory))
  (let (l_tiledLayer l_columns l_rows l_width l_height l_row l_column)
    (cl-block jreturn
        (setf l_tiledLayer (JR.lexicalField this 'f_tiledLayer))
        (setf l_columns (jm_getColumns_0 this))
        (setf l_rows (jm_getRows_0 this))
        (setf l_width (jm_getCellWidth_0 l_tiledLayer))
        (setf l_height (jm_getCellHeight_0 l_tiledLayer))
        (progn
            (setf l_column 0)
            (cl-block jbreak (while (< l_column l_columns)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_rows)
                    (cl-block jcontinue
                (jm_createInstance_4 this l_column l_row l_width l_height))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_column (JR.i32 (+ l_column 1)))))))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this BasicGeographicMapCellPositionFactory) l_geographicMapCelPositionFactoryInitVisitorInterface)
  (let (l_tiledLayer l_columns l_rows l_cellPosition l_row l_column l_commonSeps)
    (cl-block jreturn
        (setf l_tiledLayer (JR.lexicalField this 'f_tiledLayer))
        (setf l_columns (jm_getColumns_0 this))
        (setf l_rows (jm_getRows_0 this))
        (condition-case jcaught (progn
            (setf l_cellPosition nil)
            (progn
                (setf l_column 0)
                (cl-block jbreak (while (< l_column l_columns)
                    (cl-block jcontinue
                (progn
                    (setf l_row 0)
                    (cl-block jbreak (while (< l_row l_rows)
                        (cl-block jcontinue
                    (setf l_cellPosition (jm_getAt_2 this l_column l_row))
                    (jm_visit_2 l_geographicMapCelPositionFactoryInitVisitorInterface l_tiledLayer l_cellPosition))
                        (setf l_row (JR.i32 (+ l_row 1)))))))
                    (setf l_column (JR.i32 (+ l_column 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonSeps (CommonSeps.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonSeps 'f_BRACKET_OPEN)) l_rows) (slot-value l_commonSeps 'f_BRACKET_CLOSE)) (slot-value l_commonSeps 'f_BRACKET_OPEN)) l_columns) (slot-value l_commonSeps 'f_BRACKET_CLOSE))) this "visit" l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getAt_2) (cl-defgeneric jm_getAt_2 (this p1 p2)))
(cl-defmethod jm_getAt_2 ((this BasicGeographicMapCellPositionFactory) l_i_column l_i_row)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (aref (JR.lexicalField this 'f_geographicMapCellPositionArray) l_i_row) l_i_column)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BasicGeographicMapCellPositionFactory) l_anotherMapGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAt_2 this (jm_getColumn_0 l_anotherMapGeographicMapCellPosition) (jm_getRow_0 l_anotherMapGeographicMapCellPosition))))))

    
(unless (fboundp 'jm_createInstance_4) (cl-defgeneric jm_createInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createInstance_4 ((this BasicGeographicMapCellPositionFactory) l_i_column l_i_row l_width l_height)
  (let (l_cellPositionCanBeNull)
    (cl-block jreturn
        (setf l_cellPositionCanBeNull (aref (aref (JR.lexicalField this 'f_geographicMapCellPositionArray) l_i_row) l_i_column))
        (if (null l_cellPositionCanBeNull)
            (progn
            (setf l_cellPositionCanBeNull (jm_getInstance_7 (JR.lexicalField this 'f_geographicMapCellPositionFactoryInterface) (JR.lexicalField this 'f_geographicMapInterface) l_i_column l_i_row (JR.lexicalField this 'f_columns) (JR.lexicalField this 'f_rows) l_width l_height))
            (setf (aref (aref (JR.lexicalField this 'f_geographicMapCellPositionArray) l_i_row) l_i_column) l_cellPositionCanBeNull)))
        (cl-return-from jreturn l_cellPositionCanBeNull))))

    
(unless (fboundp 'jm_getColumns_0) (cl-defgeneric jm_getColumns_0 (this)))
(cl-defmethod jm_getColumns_0 ((this BasicGeographicMapCellPositionFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columns)))))

    
(unless (fboundp 'jm_getRows_0) (cl-defgeneric jm_getRows_0 (this)))
(cl-defmethod jm_getRows_0 ((this BasicGeographicMapCellPositionFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rows)))))


(JR.classPackage "BasicGeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

