;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass CustomMapGenerator (CustomMapGeneratorBase)
  ((f_customMapArray :initform nil)
   (f_raceTrackGeographicMap :initform nil)
   (f_geographicMapCellTypeFactory :initform nil)
   (f_dropCellPositionHistory :initform nil)))

    
(defun CustomMapGenerator.jnew_1 (l_raceTrackGeographicMap)
  (let ((this (make-instance 'CustomMapGenerator)))
    (CustomMapGenerator.jinit_1 this l_raceTrackGeographicMap)
    this))

(defun CustomMapGenerator.jinit_1 (this l_raceTrackGeographicMap)
  (JR.superInit "CustomMapGeneratorBase" 0 this)
    
    
    
    (setf (slot-value this 'f_dropCellPositionHistory) (DropCellPositionHistory.jm_getInstance_0))
  (let (l_mapArray l_size2)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_raceTrackGeographicMap) l_raceTrackGeographicMap)
        (setf (JR.lexicalField this 'f_geographicMapCellTypeFactory) (jm_getGeographicMapCellTypeFactory_0 (JR.lexicalField this 'f_raceTrackGeographicMap)))
        (setf l_mapArray (jm_getMapArray_0 (jm_getRaceTrackData_0 l_raceTrackGeographicMap)))
        (setf l_size2 (length (aref l_mapArray 0)))
        (setf (JR.lexicalField this 'f_customMapArray) (JR.newArray 0 (length l_mapArray) l_size2))
        (if (or (/= (length l_mapArray) (length (JR.lexicalField this 'f_customMapArray))) (/= (length (aref l_mapArray 0)) (length (aref (JR.lexicalField this 'f_customMapArray) 0))))
            (progn
            (JR.throw (JR.newException "Exception" "Array Incorrect"))))))
  this)

    
(unless (fboundp 'jm_copyMapIntoCustomMap_0) (cl-defgeneric jm_copyMapIntoCustomMap_0 (this)))
(cl-defmethod jm_copyMapIntoCustomMap_0 ((this CustomMapGenerator))
  (let (l_mapArray l_startIndex2 l_index2 l_index)
    (cl-block jreturn
        (setf l_mapArray (jm_getMapArray_0 (jm_getRaceTrackData_0 (JR.lexicalField this 'f_raceTrackGeographicMap))))
        (setf l_startIndex2 (JR.i32 (- (length (aref l_mapArray 0)) 1)))
        (progn
            (setf l_index (JR.i32 (- (length l_mapArray) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (progn
                (setf l_index2 l_startIndex2)
                (cl-block jbreak (while (>= l_index2 0)
                    (cl-block jcontinue
                (setf (aref (aref (JR.lexicalField this 'f_customMapArray) l_index) l_index2) (jm_getCustomType_3 this l_index2 l_index (aref (aref l_mapArray l_index) l_index2))))
                    (setf l_index2 (JR.i32 (- l_index2 1)))))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_getCustomType_3) (cl-defgeneric jm_getCustomType_3 (this p1 p2 p3)))
(cl-defmethod jm_getCustomType_3 ((this CustomMapGenerator) l_column l_row l_currentType)
  (let (l_emptyType l_geographicMapCellPositionFactory l_cellPosition l_layer l_rtsLayer)
    (cl-block jreturn
        (setf l_emptyType (jm_getEmptyType_0 (JR.lexicalField this 'f_geographicMapCellTypeFactory)))
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (JR.lexicalField this 'f_raceTrackGeographicMap)))
        (setf l_cellPosition (jm_getAt_2 l_geographicMapCellPositionFactory l_column l_row))
        (if (jm_isCellPositionWithDrop_1 (JR.lexicalField this 'f_dropCellPositionHistory) l_cellPosition)
            (progn
            (setf l_layer (jm_getLayerInterface_1 (JR.lexicalField this 'f_dropCellPositionHistory) l_cellPosition))
            (if (eq l_layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
                (progn
                (cl-return-from jreturn l_emptyType)))
            (setf l_rtsLayer l_layer)
            (if (not (= (jm_getType_0 l_rtsLayer) (WaypointLayer.jm_getStaticType_0)))
                (progn
                (cl-return-from jreturn l_emptyType)))))
        (cl-return-from jreturn l_currentType))))

    
(unless (fboundp 'jm_getCustomMapArray_0) (cl-defgeneric jm_getCustomMapArray_0 (this)))
(cl-defmethod jm_getCustomMapArray_0 ((this CustomMapGenerator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_customMapArray)))))
(JR.inheritStatics "CustomMapGenerator" "CustomMapGeneratorBase")


(JR.classPackage "CustomMapGenerator" "org.allbinary.media.graphics.geography.map.racetrack")

