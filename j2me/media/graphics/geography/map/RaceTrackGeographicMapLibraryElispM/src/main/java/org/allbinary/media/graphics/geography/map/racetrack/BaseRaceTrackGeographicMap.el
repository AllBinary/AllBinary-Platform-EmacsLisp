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

(defclass BaseRaceTrackGeographicMap (BasicGeographicMap)
  ((f_logUtil :initform nil)
   (f_raceTrackInfo :initform nil)
   (f_raceTrackData :initform nil)
   (f_miniGeographicMap :initform nil)))

(JR.registerInterfaces (quote BaseRaceTrackGeographicMap) (quote (RaceTrackGeographicMapInterface )))

    
(defun BaseRaceTrackGeographicMap.jnew_7 (l_raceTrackInfo l_raceTrackData l_tiledLayer l_miniGeographicMap l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
  (let ((this (make-instance 'BaseRaceTrackGeographicMap)))
    (BaseRaceTrackGeographicMap.jinit_7 this l_raceTrackInfo l_raceTrackData l_tiledLayer l_miniGeographicMap l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
    this))

(defun BaseRaceTrackGeographicMap.jinit_7 (this l_raceTrackInfo l_raceTrackData l_tiledLayer l_miniGeographicMap l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
  (let (l_miniTiledLayer l_error l_commonStrings)
    (cl-block jreturn
        (progn (JR.superInit "BasicGeographicMap" 9 this (jm_getId_0 l_raceTrackInfo) (jm_getName_0 l_raceTrackInfo) (jm_getCellTypeIdToGeographicMapCellTypeArray_0 l_raceTrackData) l_tiledLayer (jm_getForegroundBasicColor_0 l_raceTrackInfo) (jm_getBackgroundBasicColor_0 l_raceTrackInfo) l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
     nil)
        (setf (JR.lexicalField this 'f_raceTrackInfo) l_raceTrackInfo)
        (setf (JR.lexicalField this 'f_raceTrackData) l_raceTrackData)
        (setf (JR.lexicalField this 'f_miniGeographicMap) l_miniGeographicMap)
        (setf l_miniTiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_miniGeographicMap)))
        (if (/= (jm_getColumns_0 l_miniTiledLayer) (jm_getColumns_0 (jm_getGeographicMapCellPositionFactory_0 this)))
            (progn
            (setf l_error (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "RaceTrackMap has incorrect Mini Map columns: ") (jm_getColumns_0 l_miniTiledLayer)) " != ") (jm_getColumns_0 (jm_getGeographicMapCellPositionFactory_0 this)))))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
            (JR.throw (JR.newException "Exception" l_error))))
        (if (/= (jm_getRows_0 l_miniTiledLayer) (jm_getRows_0 (jm_getGeographicMapCellPositionFactory_0 this)))
            (progn
            (setf l_error "RaceTrackMap has incorrect Mini Map rows")
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
            (JR.throw (JR.newException "Exception" l_error))))))
  this)

    
(unless (fboundp 'jm_getRaceTrackInfo_0) (cl-defgeneric jm_getRaceTrackInfo_0 (this)))
(cl-defmethod jm_getRaceTrackInfo_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_raceTrackInfo)))))

    
(unless (fboundp 'jm_setRaceTrackInfo_1) (cl-defgeneric jm_setRaceTrackInfo_1 (this p1)))
(cl-defmethod jm_setRaceTrackInfo_1 ((this BaseRaceTrackGeographicMap) l_aRaceTrackInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_raceTrackInfo) l_aRaceTrackInfo))))

    
(unless (fboundp 'jm_setMiniBasicGeographicMap_1) (cl-defgeneric jm_setMiniBasicGeographicMap_1 (this p1)))
(cl-defmethod jm_setMiniBasicGeographicMap_1 ((this BaseRaceTrackGeographicMap) l_miniBasicGeographicMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_miniGeographicMap) l_miniBasicGeographicMap))))

    
(unless (fboundp 'jm_getMiniBasicGeographicMap_0) (cl-defgeneric jm_getMiniBasicGeographicMap_0 (this)))
(cl-defmethod jm_getMiniBasicGeographicMap_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_miniGeographicMap)))))

    
(unless (fboundp 'jm_getRaceTrackData_0) (cl-defgeneric jm_getRaceTrackData_0 (this)))
(cl-defmethod jm_getRaceTrackData_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_raceTrackData)))))

    
(unless (fboundp 'jm_setRaceTrackData_1) (cl-defgeneric jm_setRaceTrackData_1 (this p1)))
(cl-defmethod jm_setRaceTrackData_1 ((this BaseRaceTrackGeographicMap) l_raceTrackData)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_raceTrackData) l_raceTrackData))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getId_0) this)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getName_0) this)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicGeographicMap) (function jm_reset_0) this))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (cl-defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(cl-defmethod jm_getAllBinaryTiledLayer_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getAllBinaryTiledLayer_0) this)))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (cl-defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(cl-defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this BaseRaceTrackGeographicMap) l_cellTypeId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getCellTypeFromMapCellTypeInt_1) this l_cellTypeId)))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (cl-defgeneric jm_getCellTypeAt_1 (this p1)))
(cl-defmethod jm_getCellTypeAt_1 ((this BaseRaceTrackGeographicMap) l_cellPosition)
  (if (or (and l_cellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_cellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getCellTypeAt_1) this l_cellPosition))))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getForegroundBasicColor_0) this)))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this BaseRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote BasicGeographicMap) (function jm_getBackgroundBasicColor_0) this)))))
(JR.inheritStatics "BaseRaceTrackGeographicMap" "BasicGeographicMap")
(JR.inheritStatics "BaseRaceTrackGeographicMap" "RaceTrackGeographicMapInterface")


(JR.classPackage "BaseRaceTrackGeographicMap" "org.allbinary.media.graphics.geography.map.racetrack")

