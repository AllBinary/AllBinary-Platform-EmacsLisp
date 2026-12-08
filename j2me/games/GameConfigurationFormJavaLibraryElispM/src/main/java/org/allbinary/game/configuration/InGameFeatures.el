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
;;;; package org.allbinary.game.configuration

(defclass InGameFeatures (Init)
  ())

(defun InGameFeatures.jnew_0 ()
  (let ((this (make-instance 'InGameFeatures)))
    (InGameFeatures.jinit_0 this)
    this))

(defun InGameFeatures.jinit_0 (this)
  (JR.superInit "Init" 0 this)
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InGameFeatures))
  (let (l_LABEL l_orientationData l_exclusiveOrientationSensorVector l_inGameFeatureChoiceGroups l_inGameExclusiveOrientationSensorVectorCanBeNull l_inGameExclusiveOrientationSensorVector l_features l_exclusiveScreenButtonsVector l_touchFeatureFactory)
    (cl-block jreturn
        (setf l_LABEL "Screen Buttons")
        (setf l_orientationData (OrientationData.jm_getInstance_0))
        (setf l_exclusiveOrientationSensorVector (jm_get_1 (jm_get_0 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0)) (slot-value l_orientationData 'f_ORIENTATION_SENSOR_INPUT)))
        (setf l_inGameFeatureChoiceGroups (InGameFeatureChoiceGroups.jm_getExclusiveInstance_0))
        (if (not (null l_exclusiveOrientationSensorVector))
            (progn
            (setf l_inGameExclusiveOrientationSensorVectorCanBeNull (jm_get_1 (jm_get_0 l_inGameFeatureChoiceGroups) (slot-value l_orientationData 'f_ORIENTATION_SENSOR_INPUT)))
            (if (null l_inGameExclusiveOrientationSensorVectorCanBeNull)
                (progn
                (jm_addToInGameMenu_0 this))
                (progn
                (setf l_inGameExclusiveOrientationSensorVector l_inGameExclusiveOrientationSensorVectorCanBeNull)
                (if (= (jm_size_0 l_inGameExclusiveOrientationSensorVector) 0)
                    (progn
                    (jm_addToInGameMenu_0 this)))))))
        (setf l_features (Features.jm_getInstance_0))
        (if (or (or (jm_isFeature_1 l_features (slot-value (TouchFeatureFactory.jm_getInstance_0) 'f_SHOW_SCREEN_BUTTONS)) (jm_isFeature_1 l_features (slot-value (TouchFeatureFactory.jm_getInstance_0) 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))) (jm_isFeature_1 l_features (slot-value (TouchFeatureFactory.jm_getInstance_0) 'f_HIDE_SCREEN_BUTTONS)))
            (progn
            (setf l_exclusiveScreenButtonsVector (BasicArrayListD.jnew_0))
            (setf l_touchFeatureFactory (TouchFeatureFactory.jm_getInstance_0))
            (jm_add_1 l_exclusiveScreenButtonsVector (slot-value l_touchFeatureFactory 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
            (jm_add_1 l_exclusiveScreenButtonsVector (slot-value l_touchFeatureFactory 'f_SHOW_SCREEN_BUTTONS))
            (jm_add_1 l_exclusiveScreenButtonsVector (slot-value l_touchFeatureFactory 'f_HIDE_SCREEN_BUTTONS))
            (jm_add_2 l_inGameFeatureChoiceGroups l_LABEL l_exclusiveScreenButtonsVector))))))

    
(unless (fboundp 'jm_addToInGameMenu_0) (cl-defgeneric jm_addToInGameMenu_0 (this)))
(cl-defmethod jm_addToInGameMenu_0 ((this InGameFeatures))
  (let (l_orientationData l_inGameExclusiveOrientationSensorVector)
    (cl-block jreturn
        (setf l_orientationData (OrientationData.jm_getInstance_0))
        (setf l_inGameExclusiveOrientationSensorVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_inGameExclusiveOrientationSensorVector (slot-value (SensorFeatureFactory.jm_getInstance_0) 'f_ORIENTATION_SENSORS))
        (jm_add_1 l_inGameExclusiveOrientationSensorVector (slot-value (SensorFeatureFactory.jm_getInstance_0) 'f_NO_ORIENTATION))
        (jm_add_2 (InGameFeatureChoiceGroups.jm_getExclusiveInstance_0) (slot-value l_orientationData 'f_ORIENTATION_SENSOR_INPUT) l_inGameExclusiveOrientationSensorVector))))

    
(unless (fboundp 'jm_isAny_0) (cl-defgeneric jm_isAny_0 (this)))
(cl-defmethod jm_isAny_0 ((this InGameFeatures))
  (let (l_features l_touchFeatureFactory l_exclusiveOrientationSensorVector)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_touchFeatureFactory (TouchFeatureFactory.jm_getInstance_0))
        (if (or (or (jm_isFeature_1 l_features (slot-value l_touchFeatureFactory 'f_SHOW_SCREEN_BUTTONS)) (jm_isFeature_1 l_features (slot-value l_touchFeatureFactory 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))) (jm_isFeature_1 l_features (slot-value l_touchFeatureFactory 'f_HIDE_SCREEN_BUTTONS)))
            (progn
            (cl-return-from jreturn t)))
        (setf l_exclusiveOrientationSensorVector (jm_get_1 (jm_get_0 (GameFeatureChoiceGroups.jm_getExclusiveInstance_0)) (slot-value (OrientationData.jm_getInstance_0) 'f_ORIENTATION_SENSOR_INPUT)))
        (if (not (null l_exclusiveOrientationSensorVector))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "InGameFeatures" "Init")


(JR.classPackage "InGameFeatures" "org.allbinary.game.configuration")

