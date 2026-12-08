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

(defclass AdvancedRTSProperties (JObject)
  ((f_shakeListener :initform nil)
   (f_vibration :initform nil)
   (f_duration :initform 0)
   (f_waypointBehaviorBase :initform nil)))

    
(defun AdvancedRTSProperties.jm_createPropertiesSimulated_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvancedRTSProperties.jnew_4 (NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER) (AllBinaryNoVibration.jstatic_NO_VIBRATION) 0 (WaypointBehaviorBase.jnew_0))))))

    
(defun AdvancedRTSProperties.jm_createProperties_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvancedRTSProperties.jnew_4 (ShakeAnimationListenerFactory.jm_getInstance_0) (AllBinaryVibration.jm_getInstance_0) (JR.i32 (* (jm_intValue_0 (jm_getValue_0 (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_VIBRATION))) 100)) (WaypointBehaviorBase.jnew_0))))))

    
(defun AdvancedRTSProperties.jnew_4 (l_shakeListener l_vibration l_duration l_waypointBehaviorBase)
  (let ((this (make-instance 'AdvancedRTSProperties)))
    (AdvancedRTSProperties.jinit_4 this l_shakeListener l_vibration l_duration l_waypointBehaviorBase)
    this))

(defun AdvancedRTSProperties.jinit_4 (this l_shakeListener l_vibration l_duration l_waypointBehaviorBase)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shakeListener) l_shakeListener)
        (setf (JR.lexicalField this 'f_vibration) l_vibration)
        (setf (JR.lexicalField this 'f_duration) l_duration)
        (setf (JR.lexicalField this 'f_waypointBehaviorBase) l_waypointBehaviorBase)))
  this)


(JR.classPackage "AdvancedRTSProperties" "org.allbinary.game.layer")

