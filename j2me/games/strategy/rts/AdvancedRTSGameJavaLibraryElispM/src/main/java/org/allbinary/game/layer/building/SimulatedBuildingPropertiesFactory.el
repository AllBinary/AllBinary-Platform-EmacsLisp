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
;;;; package org.allbinary.game.layer.building

(defclass SimulatedBuildingPropertiesFactory (BuildingPropertiesFactory)
  ())

(defvar SimulatedBuildingPropertiesFactory.jcell_instanceC :jnone)
(defun SimulatedBuildingPropertiesFactory.jstatic_instanceC ()
  (when (eq SimulatedBuildingPropertiesFactory.jcell_instanceC :jnone) (setq SimulatedBuildingPropertiesFactory.jcell_instanceC nil) (setq SimulatedBuildingPropertiesFactory.jcell_instanceC (SimulatedBuildingPropertiesFactory.jnew_0)))
  SimulatedBuildingPropertiesFactory.jcell_instanceC)
(defun SimulatedBuildingPropertiesFactory.jset_instanceC (value) (setq SimulatedBuildingPropertiesFactory.jcell_instanceC value))
(gv-define-simple-setter SimulatedBuildingPropertiesFactory.jstatic_instanceC SimulatedBuildingPropertiesFactory.jset_instanceC)

(defun SimulatedBuildingPropertiesFactory.jnew_0 ()
  (let ((this (make-instance 'SimulatedBuildingPropertiesFactory)))
    (SimulatedBuildingPropertiesFactory.jinit_0 this)
    this))

(defun SimulatedBuildingPropertiesFactory.jinit_0 (this)
  (JR.superInit "BuildingPropertiesFactory" 0 this)
  this)

    
(defun SimulatedBuildingPropertiesFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimulatedBuildingPropertiesFactory.jstatic_instanceC)))))

    
(unless (fboundp 'jm_getEfficiencyPerLevel_1) (cl-defgeneric jm_getEfficiencyPerLevel_1 (this p1)))
(cl-defmethod jm_getEfficiencyPerLevel_1 ((this SimulatedBuildingPropertiesFactory) l_buildingLayer)
  (if (or (and l_buildingLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'BuildingLayer) (not (JR.instanceOf l_buildingLayer 'BuildingLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0)))))

    
(unless (fboundp 'jm_getDamageFloaters_1) (cl-defgeneric jm_getDamageFloaters_1 (this p1)))
(cl-defmethod jm_getDamageFloaters_1 ((this SimulatedBuildingPropertiesFactory) l_buildingLayer)
  (if (or (and l_buildingLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'BuildingLayer) (not (JR.instanceOf l_buildingLayer 'BuildingLayer)))) (cl-call-next-method)
  (let (l_damageFloaters)
    (cl-block jreturn
        (setf l_damageFloaters (DamageFloaters.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_damageFloatersPaintableInterface) l_damageFloaters)
        (cl-return-from jreturn l_damageFloaters)))))

    
(unless (fboundp 'jm_getHealthBar_1) (cl-defgeneric jm_getHealthBar_1 (this p1)))
(cl-defmethod jm_getHealthBar_1 ((this SimulatedBuildingPropertiesFactory) l_buildingLayer)
  (if (or (and l_buildingLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'BuildingLayer) (not (JR.instanceOf l_buildingLayer 'BuildingLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullPaintable.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this SimulatedBuildingPropertiesFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_getTrackingEvent_1) (cl-defgeneric jm_getTrackingEvent_1 (this p1)))
(cl-defmethod jm_getTrackingEvent_1 ((this SimulatedBuildingPropertiesFactory) l_buildingLayer)
  (if (or (and l_buildingLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'BuildingLayer) (not (JR.instanceOf l_buildingLayer 'BuildingLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackingEvent.jnew_1 (TrackingEventHandler.jm_getInstance_0)))))))
(JR.inheritStatics "SimulatedBuildingPropertiesFactory" "BuildingPropertiesFactory")


(JR.classPackage "SimulatedBuildingPropertiesFactory" "org.allbinary.game.layer.building")

