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

(defclass BuildingPropertiesFactory (JObject)
  ((f_damageFloatersPaintableInterface :initform nil)))

(defvar BuildingPropertiesFactory.jcell_instance :jnone)
(defun BuildingPropertiesFactory.jstatic_instance ()
  (when (eq BuildingPropertiesFactory.jcell_instance :jnone) (setq BuildingPropertiesFactory.jcell_instance nil) (setq BuildingPropertiesFactory.jcell_instance (BuildingPropertiesFactory.jnew_0)))
  BuildingPropertiesFactory.jcell_instance)
(defun BuildingPropertiesFactory.jset_instance (value) (setq BuildingPropertiesFactory.jcell_instance value))
(gv-define-simple-setter BuildingPropertiesFactory.jstatic_instance BuildingPropertiesFactory.jset_instance)

(defun BuildingPropertiesFactory.jnew_0 ()
  (let ((this (make-instance 'BuildingPropertiesFactory)))
    (BuildingPropertiesFactory.jinit_0 this)
    this))

(defun BuildingPropertiesFactory.jinit_0 (this)
    (setf (slot-value this 'f_damageFloatersPaintableInterface) (NullPaintable.jm_getInstance_0))
  this)

    
(defun BuildingPropertiesFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BuildingPropertiesFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getEfficiencyPerLevel_1) (cl-defgeneric jm_getEfficiencyPerLevel_1 (this p1)))
(cl-defmethod jm_getEfficiencyPerLevel_1 ((this BuildingPropertiesFactory) l_buildingLayer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (JR.idiv 10000 (jm_getMaxLevel_0 l_buildingLayer)) (JR.rem 10000 (jm_getMaxLevel_0 l_buildingLayer))))))))

    
(unless (fboundp 'jm_getDamageFloaters_1) (cl-defgeneric jm_getDamageFloaters_1 (this p1)))
(cl-defmethod jm_getDamageFloaters_1 ((this BuildingPropertiesFactory) l_buildingLayer)
  (let (l_damageFloaters)
    (cl-block jreturn
        (setf l_damageFloaters (DamageFloaters.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_DAMAGE_FLOATERS))
            (progn
            (setf l_damageFloaters (PtsDamageFloaters.jnew_1 l_buildingLayer))
            (setf (JR.lexicalField this 'f_damageFloatersPaintableInterface) l_damageFloaters))
            (progn
            (setf l_damageFloaters (DamageFloaters.jnew_0))))
        (cl-return-from jreturn l_damageFloaters))))

    
(unless (fboundp 'jm_getHealthBar_1) (cl-defgeneric jm_getHealthBar_1 (this p1)))
(cl-defmethod jm_getHealthBar_1 ((this BuildingPropertiesFactory) l_buildingLayer)
  (let (l_healthBar)
    (cl-block jreturn
        (setf l_healthBar (NullPaintable.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_HEALTH_BARS))
            (progn
            (setf l_healthBar (HealthBar.jnew_4 l_buildingLayer (jm_getHealthInterface_0 l_buildingLayer) (HealthBarTwodAnimation.jnew_2 l_buildingLayer (slot-value (BasicHudFactory.jm_getInstance_0) 'f_BOTTOMLEFT)) (JR.i32 (- 1))))))
        (cl-return-from jreturn l_healthBar))))

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this BuildingPropertiesFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getTrackingEvent_1) (cl-defgeneric jm_getTrackingEvent_1 (this p1)))
(cl-defmethod jm_getTrackingEvent_1 ((this BuildingPropertiesFactory) l_buildingLayer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackingEvent.jnew_1 l_buildingLayer)))))


(JR.classPackage "BuildingPropertiesFactory" "org.allbinary.game.layer.building")

