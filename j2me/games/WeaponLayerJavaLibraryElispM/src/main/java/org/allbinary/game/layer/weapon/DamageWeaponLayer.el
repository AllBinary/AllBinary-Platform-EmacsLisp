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

(defclass DamageWeaponLayer (WeaponLayer)
  ())

    
(defun DamageWeaponLayer.jnew_11 (l_name l_remoteInfo l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition l_username l_actorSessionId l_id l_multiPlayerType)
  (let ((this (make-instance 'DamageWeaponLayer)))
    (DamageWeaponLayer.jinit_11 this l_name l_remoteInfo l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition l_username l_actorSessionId l_id l_multiPlayerType)
    this))

(defun DamageWeaponLayer.jinit_11 (this l_name l_remoteInfo l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition l_username l_actorSessionId l_id l_multiPlayerType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WeaponLayer" 8 this l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition) nil)
        (jm_setCollidableInferface_1 this (CollidableDamageWeaponBehavior.jnew_1 t))))
  this)
(JR.inheritStatics "DamageWeaponLayer" "WeaponLayer")


(JR.classPackage "DamageWeaponLayer" "org.allbinary.game.layer.weapon")

