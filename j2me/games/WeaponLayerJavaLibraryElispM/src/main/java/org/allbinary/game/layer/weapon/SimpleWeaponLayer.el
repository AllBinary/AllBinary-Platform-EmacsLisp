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
;;;; package org.allbinary.game.layer.weapon

(defclass SimpleWeaponLayer (WeaponLayer)
  ())

    
(defun SimpleWeaponLayer.jm_createDestroyed_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstanceAnimation_1 (jm_getProcedural_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (ExplosionResources.jm_getInstance_0) 'f_THIRD_EXPLOSION_RESOURCE)) (jm_getInstance_1 (NullIndexedAnimationFactory.jm_getFactoryInstance_0) 0))))))

    
(defun SimpleWeaponLayer.jnew_8 (l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition)
  (let ((this (make-instance 'SimpleWeaponLayer)))
    (SimpleWeaponLayer.jinit_8 this l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition)
    this))

(defun SimpleWeaponLayer.jinit_8 (this l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WeaponLayer" 8 this l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition) nil)
        (jm_setCollidableInferface_1 this (CollidableWeaponBehavior.jnew_1 t))))
  this)
(JR.inheritStatics "SimpleWeaponLayer" "WeaponLayer")


(JR.classPackage "SimpleWeaponLayer" "org.allbinary.game.layer.weapon")

