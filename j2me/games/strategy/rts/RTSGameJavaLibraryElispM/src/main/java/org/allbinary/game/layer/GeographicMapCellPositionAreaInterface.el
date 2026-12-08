;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass GeographicMapCellPositionAreaInterface (JObject)
  ())

(defun GeographicMapCellPositionAreaInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionAreaInterface)))
    (GeographicMapCellPositionAreaInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionAreaInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNextSurroundingGeographicMapCellPosition_0) (cl-defgeneric jm_getNextSurroundingGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextSurroundingGeographicMapCellPosition_0 ((this GeographicMapCellPositionAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNextSurroundingGeographicMapCellPosition")))

    
(unless (fboundp 'jm_getOccupyingGeographicMapCellPositionList_0) (cl-defgeneric jm_getOccupyingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getOccupyingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOccupyingGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this GeographicMapCellPositionAreaInterface) l_geographicMapInterface)
  (JR.throw (JR.newException "AbstractMethodError" "update")))


(JR.classPackage "GeographicMapCellPositionAreaInterface" "org.allbinary.game.layer")

