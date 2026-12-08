;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass MultiGeographicMapBehavior (JObject)
  ())

(defun MultiGeographicMapBehavior.jnew_0 ()
  (let ((this (make-instance 'MultiGeographicMapBehavior)))
    (MultiGeographicMapBehavior.jinit_0 this)
    this))

(defun MultiGeographicMapBehavior.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCellTypeAt_3) (cl-defgeneric jm_getCellTypeAt_3 (this p1 p2 p3)))
(cl-defmethod jm_getCellTypeAt_3 ((this MultiGeographicMapBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
  (let (l_size l_cellType l_index)
    (cl-block jreturn
        (setf l_size (length l_geographicMapInterfaceArray))
        (setf l_cellType (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_cellType (jm_getCellTypeAt_1 (aref l_geographicMapInterfaceArray l_index) l_geographicMapCellPosition))
            (setf (aref l_geographicMapCellTypeArray l_index) l_cellType)))))
        (cl-return-from jreturn l_geographicMapCellTypeArray))))


(JR.classPackage "MultiGeographicMapBehavior" "org.allbinary.media.graphics.geography.map")

