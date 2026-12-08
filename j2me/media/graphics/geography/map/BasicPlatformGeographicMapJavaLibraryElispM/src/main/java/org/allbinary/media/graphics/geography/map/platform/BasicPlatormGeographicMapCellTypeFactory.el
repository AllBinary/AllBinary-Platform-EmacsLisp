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
;;;; package org.allbinary.media.graphics.geography.map.platform

(defclass BasicPlatormGeographicMapCellTypeFactory (GeographicMapCellTypeFactory)
  ((f_enumerationUtil :initform nil)
   (f_BLOCK_CELL_TYPE :initform nil)
   (f_JUMP_THRU_CELL_TYPE :initform nil)
   (f_LADDER_CELL_TYPE :initform nil)
   (f_maxTileId :initform 0)))

    
(defun BasicPlatormGeographicMapCellTypeFactory.jnew_2 (l_tileTypeToTileIdsMap l_maxTileId)
  (let ((this (make-instance 'BasicPlatormGeographicMapCellTypeFactory)))
    (BasicPlatormGeographicMapCellTypeFactory.jinit_2 this l_tileTypeToTileIdsMap l_maxTileId)
    this))

(defun BasicPlatormGeographicMapCellTypeFactory.jinit_2 (this l_tileTypeToTileIdsMap l_maxTileId)
  (JR.superInit "GeographicMapCellTypeFactory" 0 this)
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    
    
    
    
  (let (l_commonStrings l_BLOCK_CELL_TYPE l_JUMP_THRU_CELL_TYPE l_LADDER_CELL_TYPE l_PLATFORM l_JUMP_TRHU l_LADDER l_enumeration l_idsWithTypeList l_key l_basicPlatormGeographicMapCellType)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_INIT))
        (setf (JR.lexicalField this 'f_maxTileId) l_maxTileId)
        (GeographicMapCellType.jnew_2 0 0)
        (setf l_BLOCK_CELL_TYPE (BasicPlatormGeographicMapCellType.jm_createType_1 1))
        (setf l_JUMP_THRU_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_LADDER_CELL_TYPE l_BLOCK_CELL_TYPE)
        (setf l_PLATFORM "Platform")
        (setf l_JUMP_TRHU "JumpThru")
        (setf l_LADDER "Ladder")
        (setf l_enumeration (jm_keys_0 l_tileTypeToTileIdsMap))
        (setf l_idsWithTypeList nil)
        (setf l_key nil)
        (setf l_basicPlatormGeographicMapCellType nil)
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (setf l_key (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_key this (slot-value l_commonStrings 'f_INIT))
            (setf l_idsWithTypeList (jm_get_1 l_tileTypeToTileIdsMap l_key))
            (setf l_basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.jnew_1 l_idsWithTypeList))
            (if (equal l_key l_PLATFORM)
                (progn
                (setf l_BLOCK_CELL_TYPE l_basicPlatormGeographicMapCellType)))
            (if (equal l_key l_JUMP_TRHU)
                (progn
                (setf l_JUMP_THRU_CELL_TYPE l_basicPlatormGeographicMapCellType)))
            (if (equal l_key l_LADDER)
                (progn
                (setf l_LADDER_CELL_TYPE l_basicPlatormGeographicMapCellType))))))
        (setf (JR.lexicalField this 'f_BLOCK_CELL_TYPE) l_BLOCK_CELL_TYPE)
        (setf (JR.lexicalField this 'f_JUMP_THRU_CELL_TYPE) l_JUMP_THRU_CELL_TYPE)
        (setf (JR.lexicalField this 'f_LADDER_CELL_TYPE) l_LADDER_CELL_TYPE)
        (GeographicMapCellType.jnew_2 (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 1)) 0)
        (GeographicMapCellType.jnew_2 (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 2)) 0)))
  this)

    
(unless (fboundp 'jm_getStartType_0) (cl-defgeneric jm_getStartType_0 (this)))
(cl-defmethod jm_getStartType_0 ((this BasicPlatormGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 1))))))

    
(unless (fboundp 'jm_getEndType_0) (cl-defgeneric jm_getEndType_0 (this)))
(cl-defmethod jm_getEndType_0 ((this BasicPlatormGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.lexicalField this 'f_maxTileId) 2))))))

    
(unless (fboundp 'jm_getEmptyType_0) (cl-defgeneric jm_getEmptyType_0 (this)))
(cl-defmethod jm_getEmptyType_0 ((this BasicPlatormGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_isPath_1) (cl-defgeneric jm_isPath_1 (this p1)))
(cl-defmethod jm_isPath_1 ((this BasicPlatormGeographicMapCellTypeFactory) l_cellType)
  (if (or (and l_cellType (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellType) (not (JR.instanceOf l_cellType 'GeographicMapCellType)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (= (jm_getType_0 l_cellType) 0)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "BasicPlatormGeographicMapCellTypeFactory" "GeographicMapCellTypeFactory")


(JR.classPackage "BasicPlatormGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.platform")

