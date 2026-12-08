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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass RaceTrackGeographicMap (BaseRaceTrackGeographicMap)
  ((f_customMapGenerator :initform nil)))

    
(defun RaceTrackGeographicMap.jnew_7 (l_raceTrackInfo l_raceTrackData l_tiledLayerFactoryInterface l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory l_customMapGeneratorBaseFactory)
  (let ((this (make-instance 'RaceTrackGeographicMap)))
    (RaceTrackGeographicMap.jinit_7 this l_raceTrackInfo l_raceTrackData l_tiledLayerFactoryInterface l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory l_customMapGeneratorBaseFactory)
    this))

(defun RaceTrackGeographicMap.jinit_7 (this l_raceTrackInfo l_raceTrackData l_tiledLayerFactoryInterface l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory l_customMapGeneratorBaseFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseRaceTrackGeographicMap" 7 this l_raceTrackInfo l_raceTrackData (jm_getInstance_2 l_tiledLayerFactoryInterface l_raceTrackInfo l_raceTrackData) (jm_getInstance_5 (BasicGeographicMapFactory.jnew_0) l_raceTrackInfo l_raceTrackData l_tiledLayerFactoryInterface l_geographicMapCellPositionFactoryInterface l_geographicMapCellTypeFactory) l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
     nil)
        (setf (JR.lexicalField this 'f_customMapGenerator) (jm_create_1 l_customMapGeneratorBaseFactory this))))
  this)

    
(unless (fboundp 'jm_getCustomMapGenerator_0) (cl-defgeneric jm_getCustomMapGenerator_0 (this)))
(cl-defmethod jm_getCustomMapGenerator_0 ((this RaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_customMapGenerator)))))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this RaceTrackGeographicMap) l_geographicMapCellPosition)
  (let (l_customMapArray l_stringBuffer)
    (cl-block jreturn
        (setf l_customMapArray (jm_getCustomMapArray_0 (JR.lexicalField this 'f_customMapGenerator)))
        (if (>= (jm_getColumn_0 l_geographicMapCellPosition) (length (aref l_customMapArray 0)))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Column: ")
            (jm_appendint_1 l_stringBuffer (jm_getColumn_0 l_geographicMapCellPosition))
            (jm_append_1 l_stringBuffer " not in: ")
            (jm_appendint_1 l_stringBuffer (length (aref l_customMapArray 0)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))
            (if (= (jm_getColumn_0 l_geographicMapCellPosition) (length (aref l_customMapArray 0)))
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))
            (if (> (jm_getRow_0 l_geographicMapCellPosition) (length l_customMapArray))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Row: ")
            (jm_appendint_1 l_stringBuffer (jm_getRow_0 l_geographicMapCellPosition))
            (jm_append_1 l_stringBuffer " not in: ")
            (jm_appendint_1 l_stringBuffer (length l_customMapArray))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))
            (if (= (jm_getRow_0 l_geographicMapCellPosition) (length l_customMapArray))
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil))))))
        (cl-return-from jreturn t))))
(JR.inheritStatics "RaceTrackGeographicMap" "BaseRaceTrackGeographicMap")


(JR.classPackage "RaceTrackGeographicMap" "org.allbinary.media.graphics.geography.map.racetrack")

