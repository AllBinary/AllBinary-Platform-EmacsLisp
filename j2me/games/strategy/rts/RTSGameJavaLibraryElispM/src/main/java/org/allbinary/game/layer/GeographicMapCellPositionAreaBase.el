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

(defclass GeographicMapCellPositionAreaBase (JObject)
  ())

(JR.registerInterfaces (quote GeographicMapCellPositionAreaBase) (quote (GeographicMapCellPositionAreaInterface )))

(defvar GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE :jnone)
(defun GeographicMapCellPositionAreaBase.jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE ()
  (when (eq GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE :jnone) (setq GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE nil) (setq GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (GeographicMapCellPositionAreaBase.jnew_0)))
  GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE)
(defun GeographicMapCellPositionAreaBase.jset_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (value) (setq GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value))
(gv-define-simple-setter GeographicMapCellPositionAreaBase.jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE GeographicMapCellPositionAreaBase.jset_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE)

(defun GeographicMapCellPositionAreaBase.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionAreaBase)))
    (GeographicMapCellPositionAreaBase.jinit_0 this)
    this))

(defun GeographicMapCellPositionAreaBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNextSurroundingGeographicMapCellPosition_0) (cl-defgeneric jm_getNextSurroundingGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextSurroundingGeographicMapCellPosition_0 ((this GeographicMapCellPositionAreaBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getOccupyingGeographicMapCellPositionList_0) (cl-defgeneric jm_getOccupyingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getOccupyingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this GeographicMapCellPositionAreaBase) l_geographicMapInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "GeographicMapCellPositionAreaBase" "GeographicMapCellPositionAreaInterface")


(JR.classPackage "GeographicMapCellPositionAreaBase" "org.allbinary.game.layer")

