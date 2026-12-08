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

(defclass HealthBarAnimationInterfaceFactory (JObject)
  ())

(JR.registerInterfaces (quote HealthBarAnimationInterfaceFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

    
(defun HealthBarAnimationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'HealthBarAnimationInterfaceFactory)))
    (HealthBarAnimationInterfaceFactory.jinit_0 this)
    this))

(defun HealthBarAnimationInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstanceByLocation_2) (cl-defgeneric jm_getInstanceByLocation_2 (this p1 p2)))
(cl-defmethod jm_getInstanceByLocation_2 ((this HealthBarAnimationInterfaceFactory) l_layerInterface l_location)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HealthBarThreedAnimation.jnew_2 l_layerInterface l_location)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this HealthBarAnimationInterfaceFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this HealthBarAnimationInterfaceFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this HealthBarAnimationInterfaceFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "HealthBarAnimationInterfaceFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "HealthBarAnimationInterfaceFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "HealthBarAnimationInterfaceFactory" "org.allbinary.game.health")

