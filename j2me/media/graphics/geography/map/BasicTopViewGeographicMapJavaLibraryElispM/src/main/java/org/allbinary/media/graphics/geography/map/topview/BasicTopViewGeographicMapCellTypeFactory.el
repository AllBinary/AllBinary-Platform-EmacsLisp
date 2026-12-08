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
;;;; package org.allbinary.media.graphics.geography.map.topview

(defclass BasicTopViewGeographicMapCellTypeFactory (GeographicMapCellTypeFactory)
  ((f_BLOCK_CELL_TYPE :initform nil)
   (f_OFF_MAP_CELL_TYPE :initform nil)
   (f_FLOOR_CELL_TYPE :initform nil)
   (f_DOOR_CELL_TYPE :initform nil)
   (f_STAIRS_UP_CELL_TYPE :initform nil)
   (f_STAIRS_DOWN_CELL_TYPE :initform nil)
   (f_OTHER_CELL_TYPE :initform nil)
   (f_maxTileId :initform 0)))

    
(defun BasicTopViewGeographicMapCellTypeFactory.jnew_2 (l_tileTypeToTileIdsMap l_maxTileId)
  (let ((this (make-instance 'BasicTopViewGeographicMapCellTypeFactory)))
    (BasicTopViewGeographicMapCellTypeFactory.jinit_2 this l_tileTypeToTileIdsMap l_maxTileId)
    this))

(defun BasicTopViewGeographicMapCellTypeFactory.jinit_2 (this l_tileTypeToTileIdsMap l_maxTileId)
  (JR.superInit "GeographicMapCellTypeFactory" 0 this)
    
    
    
    
    
    
    
    
  (let (l_commonStrings l_basicTopViewGeographicMapStrings l_geographicMapCellTypeFactory l_geographicMapCellTypeArray l_type l_BLOCK_CELL_TYPE l_OFF_MAP_CELL_TYPE l_FLOOR_CELL_TYPE l_DOOR_CELL_TYPE l_STAIRS_UP_CELL_TYPE l_STAIRS_DOWN_CELL_TYPE l_OTHER_CELL_TYPE l_keyArray l_size l_idsWithTypeList l_key l_basicPlatormGeographicMapCellType l_index)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_maxTileId) l_maxTileId)
        (setf l_basicTopViewGeographicMapStrings (BasicTopViewGeographicMapStrings.jm_getInstance_0))
        (setf l_geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
        (setf l_geographicMapCellTypeArray (jm_getGeographicMapCellTypeArray_0 l_geographicMapCellTypeFactory))
        (setf l_type 0)
        (if (null (aref l_geographicMapCellTypeArray l_type))
            (progn
            (RaceTrackGeographicMapCellType.jnew_4 (slot-value (CommonStrings.jm_getInstance_0) 'f_UNKNOWN) l_type 999 0))
            (progn
            nil))
        (setf l_BLOCK_CELL_TYPE (BasicTopViewGeographicMapCellType.jm_createType_3 (slot-value l_basicTopViewGeographicMapStrings 'f_DEFAULT) 1 1))
        (setf l_OFF_MAP_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_FLOOR_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_DOOR_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_STAIRS_UP_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_STAIRS_DOWN_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_OTHER_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_keyArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_tileTypeToTileIdsMap))
        (setf l_size (length l_keyArray))
        (setf l_idsWithTypeList nil)
        (setf l_key nil)
        (setf l_basicPlatormGeographicMapCellType nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (aref l_keyArray l_index))
            (setf l_idsWithTypeList (jm_get_1 l_tileTypeToTileIdsMap l_key))
            (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_WALL))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_WALL) l_idsWithTypeList 1000))
                (setf l_BLOCK_CELL_TYPE l_basicPlatormGeographicMapCellType))
                (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_OFF_MAP))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_OFF_MAP) l_idsWithTypeList 1001))
                (setf l_OFF_MAP_CELL_TYPE l_basicPlatormGeographicMapCellType))
                (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_FLOOR))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_FLOOR) l_idsWithTypeList 1))
                (setf l_FLOOR_CELL_TYPE l_basicPlatormGeographicMapCellType))
                (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_DOOR))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_DOOR) l_idsWithTypeList 1))
                (setf l_DOOR_CELL_TYPE l_basicPlatormGeographicMapCellType))
                (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_STAIRS_UP))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_STAIRS_UP) l_idsWithTypeList 1))
                (setf l_STAIRS_UP_CELL_TYPE l_basicPlatormGeographicMapCellType))
                (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_STAIRS_DOWN))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_STAIRS_DOWN) l_idsWithTypeList 1))
                (setf l_STAIRS_DOWN_CELL_TYPE l_basicPlatormGeographicMapCellType))
                (if (equal l_key (slot-value l_basicTopViewGeographicMapStrings 'f_OTHER))
                (progn
                (setf l_basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value l_basicTopViewGeographicMapStrings 'f_OTHER) l_idsWithTypeList 1))
                (setf l_OTHER_CELL_TYPE l_basicPlatormGeographicMapCellType))))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_BLOCK_CELL_TYPE) l_BLOCK_CELL_TYPE)
        (setf (JR.lexicalField this 'f_OFF_MAP_CELL_TYPE) l_OFF_MAP_CELL_TYPE)
        (setf (JR.lexicalField this 'f_FLOOR_CELL_TYPE) l_FLOOR_CELL_TYPE)
        (setf (JR.lexicalField this 'f_DOOR_CELL_TYPE) l_DOOR_CELL_TYPE)
        (setf (JR.lexicalField this 'f_STAIRS_UP_CELL_TYPE) l_STAIRS_UP_CELL_TYPE)
        (setf (JR.lexicalField this 'f_STAIRS_DOWN_CELL_TYPE) l_STAIRS_DOWN_CELL_TYPE)
        (setf (JR.lexicalField this 'f_OTHER_CELL_TYPE) l_OTHER_CELL_TYPE)
        (setf l_type (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 1)))
        (if (null (aref l_geographicMapCellTypeArray l_type))
            (progn
            (RaceTrackGeographicMapCellType.jnew_4 (slot-value l_commonStrings 'f_START) l_type 1 0))
            (progn
            nil))
        (setf l_type (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 2)))
        (if (null (aref l_geographicMapCellTypeArray l_type))
            (progn
            (RaceTrackGeographicMapCellType.jnew_4 (slot-value l_commonStrings 'f_START) l_type 1 0))
            (progn
            nil))))
  this)

    
(unless (fboundp 'jm_getStartType_0) (cl-defgeneric jm_getStartType_0 (this)))
(cl-defmethod jm_getStartType_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 1))))))

    
(unless (fboundp 'jm_getEndType_0) (cl-defgeneric jm_getEndType_0 (this)))
(cl-defmethod jm_getEndType_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 2))))))

    
(unless (fboundp 'jm_getEmptyType_0) (cl-defgeneric jm_getEmptyType_0 (this)))
(cl-defmethod jm_getEmptyType_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (jm_getTypes_0 (JR.lexicalField this 'f_FLOOR_CELL_TYPE)) 0)))))

    
(unless (fboundp 'jm_isPath_1) (cl-defgeneric jm_isPath_1 (this p1)))
(cl-defmethod jm_isPath_1 ((this BasicTopViewGeographicMapCellTypeFactory) l_cellType)
  (if (or (and l_cellType (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellType) (not (JR.instanceOf l_cellType 'GeographicMapCellType)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isType_1 (JR.lexicalField this 'f_FLOOR_CELL_TYPE) l_cellType)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "key: WALL/BLOCK_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_BLOCK_CELL_TYPE))) "key: FLOOR_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_FLOOR_CELL_TYPE))) "key: OTHER_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_OTHER_CELL_TYPE))) "key: OFF_MAP_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_OFF_MAP_CELL_TYPE))) "key: DOOR_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_DOOR_CELL_TYPE))) "key: STAIRS_DOWN_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_STAIRS_DOWN_CELL_TYPE))) "key: STAIRS_UP_CELL_TYPE: ") (jm_toString_0 (JR.lexicalField this 'f_STAIRS_UP_CELL_TYPE))))))))
(JR.inheritStatics "BasicTopViewGeographicMapCellTypeFactory" "GeographicMapCellTypeFactory")


(JR.classPackage "BasicTopViewGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.topview")

