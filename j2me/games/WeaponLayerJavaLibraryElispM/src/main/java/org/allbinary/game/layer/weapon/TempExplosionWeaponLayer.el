;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.weapon

(defclass TempExplosionWeaponLayer (SimpleWeaponLayer)
  ((f_weaponProperties :initform nil)
   (f_timeDelayHelper :initform nil)))

    
(defun TempExplosionWeaponLayer.jnew_6 (l_name l_movement l_animationInterface l_rectangle l_viewPosition l_timeDelay)
  (let ((this (make-instance 'TempExplosionWeaponLayer)))
    (TempExplosionWeaponLayer.jinit_6 this l_name l_movement l_animationInterface l_rectangle l_viewPosition l_timeDelay)
    this))

(defun TempExplosionWeaponLayer.jinit_6 (this l_name l_movement l_animationInterface l_rectangle l_viewPosition l_timeDelay)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SimpleWeaponLayer" 8 this l_name (RemoteInfo.jstatic_REMOTE_INFO) (JR.i32 (- 1)) l_movement l_animationInterface (SimpleWeaponLayer.jm_createDestroyed_0) l_rectangle l_viewPosition)
    (setf (slot-value this 'f_weaponProperties) (WeaponProperties.jnew_5 (JR.i64 (- 1)) (JR.i64 (- 1)) 0 1000 (JR.i16 0)))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 0)) nil)
        (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) l_timeDelay)))
  this)

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this TempExplosionWeaponLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (jm_collide_2 (jm_getCollidableInferface_0 this) this this)
            (setf (JR.lexicalField this 'f_totalDamage) (JR.i32 (+ (jm_getInitDamage_0 this) 1)))))
        (JR.superCall (quote SimpleWeaponLayer) (function jm_processTick_1) this l_allBinaryLayerManager))))
(JR.inheritStatics "TempExplosionWeaponLayer" "SimpleWeaponLayer")


(JR.classPackage "TempExplosionWeaponLayer" "org.allbinary.game.layer.weapon")

