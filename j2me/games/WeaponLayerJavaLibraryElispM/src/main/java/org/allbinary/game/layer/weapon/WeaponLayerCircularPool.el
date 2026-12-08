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

(defclass WeaponLayerCircularPool (AllBinaryLayerCircularPool)
  ())

    
(defun WeaponLayerCircularPool.jnew_0 ()
  (let ((this (make-instance 'WeaponLayerCircularPool)))
    (WeaponLayerCircularPool.jinit_0 this)
    this))

(defun WeaponLayerCircularPool.jinit_0 (this)
  (JR.superInit "AllBinaryLayerCircularPool" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstanceWeaponLayer_8) (cl-defgeneric jm_getInstanceWeaponLayer_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_getInstanceWeaponLayer_8 ((this WeaponLayerCircularPool) l_sourceLayerInterface l_x l_y l_z l_angle l_otherAngle l_weaponProperties l_scoreable)
  (let (l_weaponLayer)
    (cl-block jreturn
        (setf l_weaponLayer (JR.superCall (quote AllBinaryLayerCircularPool) (function jm_getNextInstance_0) this))
        (jm_initXYZ_3 l_weaponLayer l_x l_y l_z)
        (jm_init_5 l_weaponLayer l_sourceLayerInterface l_angle l_otherAngle l_weaponProperties l_scoreable)
        (cl-return-from jreturn l_weaponLayer))))
(JR.inheritStatics "WeaponLayerCircularPool" "AllBinaryLayerCircularPool")


(JR.classPackage "WeaponLayerCircularPool" "org.allbinary.game.layer.weapon")

