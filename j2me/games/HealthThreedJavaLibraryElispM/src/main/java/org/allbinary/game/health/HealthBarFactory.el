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
;;;; package org.allbinary.game.health

(defclass HealthBarFactory (JObject)
  ())

(defun HealthBarFactory.jnew_0 ()
  (let ((this (make-instance 'HealthBarFactory)))
    (HealthBarFactory.jinit_0 this)
    this))

(defun HealthBarFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this HealthBarFactory) l_layerInterface l_healthInterface l_location l_direction)
  (let (l_featuredAnimationInterfaceFactoryInterfaceFactory l_healthBarAnimationInterfaceFactory)
    (cl-block jreturn
        (if (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0))
            (progn
            (setf l_featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))
            (setf l_healthBarAnimationInterfaceFactory (jm_get_1 l_featuredAnimationInterfaceFactoryInterfaceFactory (Health.jstatic_NAME)))
            (cl-return-from jreturn (HealthBar.jnew_4 l_layerInterface l_healthInterface (jm_getInstanceByLocation_2 l_healthBarAnimationInterfaceFactory l_layerInterface l_location) l_direction)))
            (progn
            (cl-return-from jreturn (HealthBar.jnew_4 l_layerInterface l_healthInterface (HealthBarTwodAnimation.jnew_2 l_layerInterface l_location) l_direction)))))))


(JR.classPackage "HealthBarFactory" "org.allbinary.game.health")

