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
;;;; package org.allbinary.game.ag.layer.weapon.mine

(defclass MineLayer (SimpleWeaponLayer)
  ((f_viewPositionEventHandler :initform nil)))

(defvar MineLayer.jcell_NAME :jnone)
(defun MineLayer.jstatic_NAME ()
  (when (eq MineLayer.jcell_NAME :jnone) (setq MineLayer.jcell_NAME nil) (setq MineLayer.jcell_NAME "MineLayer"))
  MineLayer.jcell_NAME)
(defun MineLayer.jset_NAME (value) (setq MineLayer.jcell_NAME value))
(gv-define-simple-setter MineLayer.jstatic_NAME MineLayer.jset_NAME)

    
(defun MineLayer.jnew_1 (l_viewPosition)
  (let ((this (make-instance 'MineLayer)))
    (MineLayer.jinit_1 this l_viewPosition)
    this))

(defun MineLayer.jinit_1 (this l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SimpleWeaponLayer" 8 this (MineLayer.jstatic_NAME) (RemoteInfo.jstatic_REMOTE_INFO) (JR.i32 (- 1)) (jm_getMovmentInstance_0 (NoMovementFactory.jm_getInstance_0)) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (MineWeaponResources.jm_getInstance_0) 'f_RESOURCE)) 0) (SimpleWeaponLayer.jm_createDestroyed_0) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 10 10) l_viewPosition)
    (setf (slot-value this 'f_viewPositionEventHandler) (ViewPositionEventHandler.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_initXYZ_3) (cl-defgeneric jm_initXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_initXYZ_3 ((this MineLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_setPosition_3 this (JR.i32 (+ l_x 5)) (JR.i32 (+ l_y 5)) l_z)
        (jm_addListener_1 (JR.lexicalField this 'f_viewPositionEventHandler) this)
        (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (DropWeaponSound.jm_getInstance_0)))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this MineLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalDamage) (JR.i32 (+ (jm_getInitDamage_0 this) 1))))))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this MineLayer) l_damageType)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SimpleWeaponLayer) (function jm_getDamage_1) this l_damageType)
        (cl-return-from jreturn (jm_getInitDamage_0 this)))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this MineLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SimpleWeaponLayer) (function jm_setDestroyed_1) this l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (JR.lexicalField this 'f_viewPositionEventHandler) this))))))
(JR.inheritStatics "MineLayer" "SimpleWeaponLayer")


(JR.classPackage "MineLayer" "org.allbinary.game.ag.layer.weapon.mine")

