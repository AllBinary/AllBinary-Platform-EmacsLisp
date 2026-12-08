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
;;;; package org.allbinary.game.layer

(defclass AdvancedPlayerOwnedRTSLayers (PlayerOwnedRTSLayers)
  ((f_unitsList :initform nil)
   (f_waypointsList :initform nil)
   (f_buildingList :initform nil)
   (f_baseList :initform nil)
   (f_garrisonList :initform nil)
   (f_houseList :initform nil)
   (f_labList :initform nil)
   (f_factoryList :initform nil)))

(defun AdvancedPlayerOwnedRTSLayers.jnew_0 ()
  (let ((this (make-instance 'AdvancedPlayerOwnedRTSLayers)))
    (AdvancedPlayerOwnedRTSLayers.jinit_0 this)
    this))

(defun AdvancedPlayerOwnedRTSLayers.jinit_0 (this)
  (JR.superInit "PlayerOwnedRTSLayers" 0 this)
    (setf (slot-value this 'f_unitsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_waypointsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_buildingList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_baseList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_garrisonList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_houseList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_labList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_factoryList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_addUnit_1) (cl-defgeneric jm_addUnit_1 (this p1)))
(cl-defmethod jm_addUnit_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_unitsList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_addWaypoint_1) (cl-defgeneric jm_addWaypoint_1 (this p1)))
(cl-defmethod jm_addWaypoint_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_waypointsList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_addBase_1) (cl-defgeneric jm_addBase_1 (this p1)))
(cl-defmethod jm_addBase_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_baseList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_buildingList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_addGarrison_1) (cl-defgeneric jm_addGarrison_1 (this p1)))
(cl-defmethod jm_addGarrison_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_garrisonList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_buildingList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_addHouse_1) (cl-defgeneric jm_addHouse_1 (this p1)))
(cl-defmethod jm_addHouse_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_houseList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_buildingList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_addLab_1) (cl-defgeneric jm_addLab_1 (this p1)))
(cl-defmethod jm_addLab_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_labList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_buildingList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_addFactory_1) (cl-defgeneric jm_addFactory_1 (this p1)))
(cl-defmethod jm_addFactory_1 ((this AdvancedPlayerOwnedRTSLayers) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_factoryList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_buildingList) l_rtsLayer)
        (jm_add_1 (JR.lexicalField this 'f_rtsLayerList) l_rtsLayer))))

    
(unless (fboundp 'jm_removeUnit_1) (cl-defgeneric jm_removeUnit_1 (this p1)))
(cl-defmethod jm_removeUnit_1 ((this AdvancedPlayerOwnedRTSLayers) l_gameLayer)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_unitsList) l_gameLayer)
        (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_gameLayer))))

    
(unless (fboundp 'jm_removeWaypoint_1) (cl-defgeneric jm_removeWaypoint_1 (this p1)))
(cl-defmethod jm_removeWaypoint_1 ((this AdvancedPlayerOwnedRTSLayers) l_gameLayer)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_waypointsList) l_gameLayer)
        (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_gameLayer))))

    
(unless (fboundp 'jm_getUnitsList_0) (cl-defgeneric jm_getUnitsList_0 (this)))
(cl-defmethod jm_getUnitsList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_unitsList)))))

    
(unless (fboundp 'jm_getWaypointsList_0) (cl-defgeneric jm_getWaypointsList_0 (this)))
(cl-defmethod jm_getWaypointsList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointsList)))))

    
(unless (fboundp 'jm_getBaseList_0) (cl-defgeneric jm_getBaseList_0 (this)))
(cl-defmethod jm_getBaseList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_baseList)))))

    
(unless (fboundp 'jm_getGarrisonList_0) (cl-defgeneric jm_getGarrisonList_0 (this)))
(cl-defmethod jm_getGarrisonList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_garrisonList)))))

    
(unless (fboundp 'jm_getHouseList_0) (cl-defgeneric jm_getHouseList_0 (this)))
(cl-defmethod jm_getHouseList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_houseList)))))

    
(unless (fboundp 'jm_getLabList_0) (cl-defgeneric jm_getLabList_0 (this)))
(cl-defmethod jm_getLabList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_labList)))))

    
(unless (fboundp 'jm_getFactoryList_0) (cl-defgeneric jm_getFactoryList_0 (this)))
(cl-defmethod jm_getFactoryList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_factoryList)))))

    
(unless (fboundp 'jm_getTotalBuildings_0) (cl-defgeneric jm_getTotalBuildings_0 (this)))
(cl-defmethod jm_getTotalBuildings_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_size_0 (JR.lexicalField this 'f_baseList)) (jm_size_0 (JR.lexicalField this 'f_garrisonList)))) (jm_size_0 (JR.lexicalField this 'f_houseList)))) (jm_size_0 (JR.lexicalField this 'f_labList)))) (jm_size_0 (JR.lexicalField this 'f_factoryList))))))))

    
(unless (fboundp 'jm_removeBuilding_1) (cl-defgeneric jm_removeBuilding_1 (this p1)))
(cl-defmethod jm_removeBuilding_1 ((this AdvancedPlayerOwnedRTSLayers) l_layerInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_buildingList) l_layerInterface)
        (if (jm_remove_1 (jm_getBaseList_0 this) l_layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_layerInterface))
            (if (jm_remove_1 (jm_getFactoryList_0 this) l_layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_layerInterface))
            (if (jm_remove_1 (jm_getGarrisonList_0 this) l_layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_layerInterface))
            (if (jm_remove_1 (jm_getLabList_0 this) l_layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_layerInterface))
            (if (jm_remove_1 (jm_getHouseList_0 this) l_layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_rtsLayerList) l_layerInterface))))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote PlayerOwnedRTSLayers) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer " Bases: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getBaseList_0 this)))
        (jm_append_1 l_stringBuffer " Factory: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getFactoryList_0 this)))
        (jm_append_1 l_stringBuffer " Garrison: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getGarrisonList_0 this)))
        (jm_append_1 l_stringBuffer " Labs: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getLabList_0 this)))
        (jm_append_1 l_stringBuffer " Houses: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getHouseList_0 this)))
        (jm_append_1 l_stringBuffer " Waypoints: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getWaypointsList_0 this)))
        (jm_append_1 l_stringBuffer " Units: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (jm_getUnitsList_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getBuildingList_0) (cl-defgeneric jm_getBuildingList_0 (this)))
(cl-defmethod jm_getBuildingList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_buildingList)))))
(JR.inheritStatics "AdvancedPlayerOwnedRTSLayers" "PlayerOwnedRTSLayers")


(JR.classPackage "AdvancedPlayerOwnedRTSLayers" "org.allbinary.game.layer")

