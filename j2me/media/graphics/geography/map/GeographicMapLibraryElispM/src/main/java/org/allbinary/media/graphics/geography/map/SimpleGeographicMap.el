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

(defclass SimpleGeographicMap (JObject)
  ((f_commonStrings :initform nil)
   (f_id :initform nil)
   (f_name :initform nil)
   (f_cellTypeIdToGeographicMapCellType :initform nil)
   (f_tiledLayer :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_backgroundBasicColor :initform nil)
   (f_geographicMapCellTypeFactory :initform nil)))

    
(defun SimpleGeographicMap.jnew_6 (l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor)
  (let ((this (make-instance 'SimpleGeographicMap)))
    (SimpleGeographicMap.jinit_6 this l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor)
    this))

(defun SimpleGeographicMap.jinit_6 (this l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_foregroundBasicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR))
    (setf (slot-value this 'f_backgroundBasicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR))
    (setf (slot-value this 'f_geographicMapCellTypeFactory) (GeographicMapCellTypeFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_cellTypeIdToGeographicMapCellType) l_cellTypeIdToGeographicMapCellType)
        (setf (JR.lexicalField this 'f_tiledLayer) l_tiledLayer)
        (jm_setBackgroundBasicColor_1 this l_backgroundBasicColor)
        (jm_setForegroundBasicColor_1 this l_foregroundBasicColor)))
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this SimpleGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SimpleGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this SimpleGeographicMap))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (cl-defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(cl-defmethod jm_getAllBinaryTiledLayer_0 ((this SimpleGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tiledLayer)))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (cl-defgeneric jm_getCellTypeAt_1 (this p1)))
(cl-defmethod jm_getCellTypeAt_1 ((this SimpleGeographicMap) l_cellPosition)
  (let (l_i_column l_i_row l_cellTypeId)
    (cl-block jreturn
        (setf l_i_column (jm_getColumn_0 l_cellPosition))
        (setf l_i_row (jm_getRow_0 l_cellPosition))
        (setf l_cellTypeId (jm_getCell_2 (JR.lexicalField this 'f_tiledLayer) l_i_column l_i_row))
        (if (< l_cellTypeId 0)
            (progn
            (setf l_cellTypeId (jm_getAnimatedTile_1 (JR.lexicalField this 'f_tiledLayer) l_cellTypeId))))
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_geographicMapCellTypeFactory) (aref (JR.lexicalField this 'f_cellTypeIdToGeographicMapCellType) l_cellTypeId))))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (cl-defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(cl-defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this SimpleGeographicMap) l_cellTypeId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_cellTypeIdToGeographicMapCellType) l_cellTypeId)))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this SimpleGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_foregroundBasicColor)))))

    
(unless (fboundp 'jm_setForegroundBasicColor_1) (cl-defgeneric jm_setForegroundBasicColor_1 (this p1)))
(cl-defmethod jm_setForegroundBasicColor_1 ((this SimpleGeographicMap) l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this SimpleGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_backgroundBasicColor)))))

    
(unless (fboundp 'jm_setBackgroundBasicColor_1) (cl-defgeneric jm_setBackgroundBasicColor_1 (this p1)))
(cl-defmethod jm_setBackgroundBasicColor_1 ((this SimpleGeographicMap) l_backgroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor))))


(JR.classPackage "SimpleGeographicMap" "org.allbinary.media.graphics.geography.map")

