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

(defclass RaceTrackData (JObject)
  ((f_tileSetImage :initform nil)
   (f_miniTileSetImage :initform nil)
   (f_cellWidth :initform 0)
   (f_cellHeight :initform 0)
   (f_miniCellWidth :initform 0)
   (f_miniCellHeight :initform 0)
   (f_mapArray :initform nil)
   (f_cellTypeIdToGeographicMapCellTypeArray :initform nil)
   (f_NO_OVER_PASSES_ARRAY :initform nil)
   (f_overPassGeographicMapCellPositionArray :initform nil)
   (f_id :initform nil)))

    
(defun RaceTrackData.jnew_7 (l_id l_cellWidth l_cellHeight l_miniCellWidth l_miniCellHeight l_cellTypeIdToGeographicMapCellTypeArray l_mapArray)
  (let ((this (make-instance 'RaceTrackData)))
    (RaceTrackData.jinit_7 this l_id l_cellWidth l_cellHeight l_miniCellWidth l_miniCellHeight l_cellTypeIdToGeographicMapCellTypeArray l_mapArray)
    this))

(defun RaceTrackData.jinit_7 (this l_id l_cellWidth l_cellHeight l_miniCellWidth l_miniCellHeight l_cellTypeIdToGeographicMapCellTypeArray l_mapArray)
    (setf (slot-value this 'f_tileSetImage) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_miniTileSetImage) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_cellWidth) 0)
    (setf (slot-value this 'f_cellHeight) 0)
    (setf (slot-value this 'f_miniCellWidth) 0)
    (setf (slot-value this 'f_miniCellHeight) 0)
    (setf (slot-value this 'f_mapArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY))
    (setf (slot-value this 'f_cellTypeIdToGeographicMapCellTypeArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
    (setf (slot-value this 'f_NO_OVER_PASSES_ARRAY) (JR.newArray nil 0))
    (setf (slot-value this 'f_overPassGeographicMapCellPositionArray) (JR.lexicalField this 'f_NO_OVER_PASSES_ARRAY))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id)
        (setf (JR.lexicalField this 'f_cellWidth) l_cellWidth)
        (setf (JR.lexicalField this 'f_cellHeight) l_cellHeight)
        (setf (JR.lexicalField this 'f_miniCellWidth) l_miniCellWidth)
        (setf (JR.lexicalField this 'f_miniCellHeight) l_miniCellHeight)
        (setf (JR.lexicalField this 'f_mapArray) l_mapArray)
        (setf (JR.lexicalField this 'f_cellTypeIdToGeographicMapCellTypeArray) l_cellTypeIdToGeographicMapCellTypeArray)))
  this)

    
(unless (fboundp 'jm_setMapArray_1) (cl-defgeneric jm_setMapArray_1 (this p1)))
(cl-defmethod jm_setMapArray_1 ((this RaceTrackData) l_mapArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mapArray) l_mapArray))))

    
(unless (fboundp 'jm_getMapArray_0) (cl-defgeneric jm_getMapArray_0 (this)))
(cl-defmethod jm_getMapArray_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mapArray)))))

    
(unless (fboundp 'jm_setCellTypeIdToGeographicMapCellTypeArray_1) (cl-defgeneric jm_setCellTypeIdToGeographicMapCellTypeArray_1 (this p1)))
(cl-defmethod jm_setCellTypeIdToGeographicMapCellTypeArray_1 ((this RaceTrackData) l_cellTypeIdToGeographicMapCellTypeArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cellTypeIdToGeographicMapCellTypeArray) l_cellTypeIdToGeographicMapCellTypeArray))))

    
(unless (fboundp 'jm_getCellTypeIdToGeographicMapCellTypeArray_0) (cl-defgeneric jm_getCellTypeIdToGeographicMapCellTypeArray_0 (this)))
(cl-defmethod jm_getCellTypeIdToGeographicMapCellTypeArray_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellTypeIdToGeographicMapCellTypeArray)))))

    
(unless (fboundp 'jm_setCellWidth_1) (cl-defgeneric jm_setCellWidth_1 (this p1)))
(cl-defmethod jm_setCellWidth_1 ((this RaceTrackData) l_cellWidth)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cellWidth) l_cellWidth))))

    
(unless (fboundp 'jm_getCellWidth_0) (cl-defgeneric jm_getCellWidth_0 (this)))
(cl-defmethod jm_getCellWidth_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellWidth)))))

    
(unless (fboundp 'jm_setCellHeight_1) (cl-defgeneric jm_setCellHeight_1 (this p1)))
(cl-defmethod jm_setCellHeight_1 ((this RaceTrackData) l_cellHeight)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cellHeight) l_cellHeight))))

    
(unless (fboundp 'jm_getCellHeight_0) (cl-defgeneric jm_getCellHeight_0 (this)))
(cl-defmethod jm_getCellHeight_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellHeight)))))

    
(unless (fboundp 'jm_getOverPassGeographicMapCellPositionArray_0) (cl-defgeneric jm_getOverPassGeographicMapCellPositionArray_0 (this)))
(cl-defmethod jm_getOverPassGeographicMapCellPositionArray_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_overPassGeographicMapCellPositionArray)))))

    
(unless (fboundp 'jm_setOverPassGeographicMapCellPositionArray_1) (cl-defgeneric jm_setOverPassGeographicMapCellPositionArray_1 (this p1)))
(cl-defmethod jm_setOverPassGeographicMapCellPositionArray_1 ((this RaceTrackData) l_overPassGeographicMapCellPositionArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_overPassGeographicMapCellPositionArray) l_overPassGeographicMapCellPositionArray))))

    
(unless (fboundp 'jm_getTileSetImage_0) (cl-defgeneric jm_getTileSetImage_0 (this)))
(cl-defmethod jm_getTileSetImage_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tileSetImage)))))

    
(unless (fboundp 'jm_setTileSetImage_1) (cl-defgeneric jm_setTileSetImage_1 (this p1)))
(cl-defmethod jm_setTileSetImage_1 ((this RaceTrackData) l_tileSetImage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tileSetImage) l_tileSetImage))))

    
(unless (fboundp 'jm_getMiniTileSetImage_0) (cl-defgeneric jm_getMiniTileSetImage_0 (this)))
(cl-defmethod jm_getMiniTileSetImage_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_miniTileSetImage)))))

    
(unless (fboundp 'jm_setMiniTileSetImage_1) (cl-defgeneric jm_setMiniTileSetImage_1 (this p1)))
(cl-defmethod jm_setMiniTileSetImage_1 ((this RaceTrackData) l_miniTileSetImage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_miniTileSetImage) l_miniTileSetImage))))

    
(unless (fboundp 'jm_getMiniCellWidth_0) (cl-defgeneric jm_getMiniCellWidth_0 (this)))
(cl-defmethod jm_getMiniCellWidth_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_miniCellWidth)))))

    
(unless (fboundp 'jm_setMiniCellWidth_1) (cl-defgeneric jm_setMiniCellWidth_1 (this p1)))
(cl-defmethod jm_setMiniCellWidth_1 ((this RaceTrackData) l_miniCellWidth)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_miniCellWidth) l_miniCellWidth))))

    
(unless (fboundp 'jm_getMiniCellHeight_0) (cl-defgeneric jm_getMiniCellHeight_0 (this)))
(cl-defmethod jm_getMiniCellHeight_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_miniCellHeight)))))

    
(unless (fboundp 'jm_setMiniCellHeight_1) (cl-defgeneric jm_setMiniCellHeight_1 (this p1)))
(cl-defmethod jm_setMiniCellHeight_1 ((this RaceTrackData) l_miniCellHeight)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_miniCellHeight) l_miniCellHeight))))

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this RaceTrackData) l_id)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this RaceTrackData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))


(JR.classPackage "RaceTrackData" "org.allbinary.media.graphics.geography.map.racetrack")

