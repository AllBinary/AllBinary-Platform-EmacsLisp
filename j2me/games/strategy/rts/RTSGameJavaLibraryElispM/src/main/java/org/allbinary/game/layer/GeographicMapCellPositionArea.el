;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass GeographicMapCellPositionArea (GeographicMapCellPositionAreaBase)
  ((f_cellPositionsUtil :initform nil)
   (f_layerCoveringCellPositionsUtil :initform nil)
   (f_reusableOccupyingGeographicMapCellPositionList :initform nil)
   (f_reusableSurroundingGeographicMapCellPositionList :initform nil)
   (f_surroundingCircularIndexUtil :initform nil)
   (f_layerInterface :initform nil)
   (f_LIST :initform nil)
   (f_occupyingGeographicMapCellPositionList :initform nil)
   (f_surroundingGeographicMapCellPositionList :initform nil)))

    
(defun GeographicMapCellPositionArea.jnew_1 (l_layerInterface)
  (let ((this (make-instance 'GeographicMapCellPositionArea)))
    (GeographicMapCellPositionArea.jinit_1 this l_layerInterface)
    this))

(defun GeographicMapCellPositionArea.jinit_1 (this l_layerInterface)
  (JR.superInit "GeographicMapCellPositionAreaBase" 0 this)
    (setf (slot-value this 'f_cellPositionsUtil) (CellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_layerCoveringCellPositionsUtil) (LayerCoveringCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_reusableOccupyingGeographicMapCellPositionList) (BasicArrayListS.jnew_1 4))
    (setf (slot-value this 'f_reusableSurroundingGeographicMapCellPositionList) (BasicArrayListS.jnew_1 12))
    (setf (slot-value this 'f_surroundingCircularIndexUtil) (CircularIndexUtil.jm_createInstance_1 0))
    
    (setf (slot-value this 'f_LIST) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_occupyingGeographicMapCellPositionList) (JR.lexicalField this 'f_LIST))
    (setf (slot-value this 'f_surroundingGeographicMapCellPositionList) (JR.lexicalField this 'f_LIST))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface)))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this GeographicMapCellPositionArea) l_geographicMapInterface)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_occupyingGeographicMapCellPositionList) (jm_getAllXY_5 (JR.lexicalField this 'f_layerCoveringCellPositionsUtil) l_geographicMapInterface (JR.lexicalField this 'f_layerInterface) (jm_getXP_0 (JR.lexicalField this 'f_layerInterface)) (jm_getYP_0 (JR.lexicalField this 'f_layerInterface)) (JR.lexicalField this 'f_reusableOccupyingGeographicMapCellPositionList)))
        (setf (JR.lexicalField this 'f_surroundingGeographicMapCellPositionList) (jm_getAllSurrounding_3 (JR.lexicalField this 'f_cellPositionsUtil) l_geographicMapInterface (JR.lexicalField this 'f_occupyingGeographicMapCellPositionList) (JR.lexicalField this 'f_reusableSurroundingGeographicMapCellPositionList)))
        (jm_setSize_1 (JR.lexicalField this 'f_surroundingCircularIndexUtil) (jm_size_0 (JR.lexicalField this 'f_surroundingGeographicMapCellPositionList)))))))

    
(unless (fboundp 'jm_getOccupyingGeographicMapCellPositionList_0) (cl-defgeneric jm_getOccupyingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getOccupyingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_occupyingGeographicMapCellPositionList)))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionArea))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_surroundingGeographicMapCellPositionList)))))

    
(unless (fboundp 'jm_getNextSurroundingGeographicMapCellPosition_0) (cl-defgeneric jm_getNextSurroundingGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextSurroundingGeographicMapCellPosition_0 ((this GeographicMapCellPositionArea))
  (let (l_geographicMapCellPosition)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_get_1 (JR.lexicalField this 'f_surroundingGeographicMapCellPositionList) (jm_getIndex_0 (JR.lexicalField this 'f_surroundingCircularIndexUtil))))
        (jm_next_0 (JR.lexicalField this 'f_surroundingCircularIndexUtil))
        (cl-return-from jreturn l_geographicMapCellPosition))))
(JR.inheritStatics "GeographicMapCellPositionArea" "GeographicMapCellPositionAreaBase")


(JR.classPackage "GeographicMapCellPositionArea" "org.allbinary.game.layer")

