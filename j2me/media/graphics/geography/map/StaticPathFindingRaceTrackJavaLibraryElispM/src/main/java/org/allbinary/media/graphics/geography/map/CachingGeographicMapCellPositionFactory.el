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

(defclass CachingGeographicMapCellPositionFactory (BasicGeographicMapCellPositionFactory)
  ())

    
(defun CachingGeographicMapCellPositionFactory.jnew_1 (l_geographicMapInterface)
  (let ((this (make-instance 'CachingGeographicMapCellPositionFactory)))
    (CachingGeographicMapCellPositionFactory.jinit_1 this l_geographicMapInterface)
    this))

(defun CachingGeographicMapCellPositionFactory.jinit_1 (this l_geographicMapInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicGeographicMapCellPositionFactory" 1 this l_geographicMapInterface) nil)))
  this)

    
(unless (fboundp 'jm_createInstance_4) (cl-defgeneric jm_createInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createInstance_4 ((this CachingGeographicMapCellPositionFactory) l_i_column l_i_row l_width l_height)
  (let (l_hashtable l_cellPositionKey l_cellPositionCanBeNull)
    (cl-block jreturn
        (setf l_hashtable (GeographicMapCellPositionFactory.jm_getHashtable_0))
        (setf l_cellPositionKey (CellPosition.jm_toStringColRow_2 l_i_column l_i_row))
        (setf l_cellPositionCanBeNull (jm_get_1 l_hashtable l_cellPositionKey))
        (if (null l_cellPositionCanBeNull)
            (progn
            (setf l_cellPositionCanBeNull (jm_getInstance_7 (JR.lexicalField this 'f_geographicMapCellPositionFactoryInterface) (JR.lexicalField this 'f_geographicMapInterface) l_i_column l_i_row (jm_getColumns_0 this) (jm_getRows_0 this) l_width l_height))
            (setf (aref (aref (JR.lexicalField this 'f_geographicMapCellPositionArray) l_i_row) l_i_column) l_cellPositionCanBeNull)
            (jm_put_2 l_hashtable l_cellPositionKey l_cellPositionCanBeNull)))
        (cl-return-from jreturn l_cellPositionCanBeNull))))
(JR.inheritStatics "CachingGeographicMapCellPositionFactory" "BasicGeographicMapCellPositionFactory")


(JR.classPackage "CachingGeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

