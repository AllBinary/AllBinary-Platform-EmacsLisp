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

(defclass MineCountedPickedUpLayerInterfaceFactory (CountedPickedUpLayerInterfaceFactory)
  ((f_weaponLayerCircularStaticPool :initform nil)
   (f_weaponProperties :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)))

(defvar MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone)
(defun MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface ()
  (when (eq MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone) (setq MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface nil) (setq MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(defun MineCountedPickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface (value) (setq MineCountedPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))
(gv-define-simple-setter MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface MineCountedPickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface)

    
(defun MineCountedPickedUpLayerInterfaceFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface) (MineCountedPickedUpLayerInterfaceFactory.jnew_0)))))

    
(defun MineCountedPickedUpLayerInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'MineCountedPickedUpLayerInterfaceFactory)))
    (MineCountedPickedUpLayerInterfaceFactory.jinit_0 this)
    this))

(defun MineCountedPickedUpLayerInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CountedPickedUpLayerInterfaceFactory" 3 this (slot-value (PickedUpLayerTypeFactory.jm_getInstance_0) 'f_MINE) (IconLayerFactory.jm_getInstance_3 (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (MineWeaponResources.jm_getInstance_0) 'f_DROP_ICON_RESOURCE)) 0) 10 10) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (MineWeaponResources.jm_getInstance_0) 'f_DROP_RESOURCE)) 0))
    (setf (slot-value this 'f_weaponLayerCircularStaticPool) (MineLayerCircularStaticPool.jm_getInstance_0))
    (setf (slot-value this 'f_weaponProperties) (WeaponProperties.jnew_5 (JR.i64 (- 1)) (JR.i64 (- 1)) 0 8000 (JR.i16 10)))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0)) nil)))
  this)

    
(defun MineCountedPickedUpLayerInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this MineCountedPickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 3))))

    
(unless (fboundp 'jm_getNextInstance_4) (cl-defgeneric jm_getNextInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getNextInstance_4 ((this MineCountedPickedUpLayerInterfaceFactory) l_hashtable l_x l_y l_z)
  (if (or (and l_hashtable (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABHashtable) (not (JR.instanceOf l_hashtable 'ABHashtable)))) (cl-call-next-method)
  (let (l_sourceLayerInterface l_angle l_scoreableInterface)
    (cl-block jreturn
        (setf l_sourceLayerInterface (jm_get_1 l_hashtable (jm_getAt_1 (JR.lexicalField this 'f_smallIntegerSingletonFactory) 0)))
        (setf l_angle (jm_get_1 l_hashtable (jm_getAt_1 (JR.lexicalField this 'f_smallIntegerSingletonFactory) 1)))
        (setf l_scoreableInterface l_sourceLayerInterface)
        (cl-return-from jreturn (jm_getInstanceWeaponLayer_8 (JR.lexicalField this 'f_weaponLayerCircularStaticPool) l_sourceLayerInterface l_x l_y l_z (jm_intValue_0 l_angle) 0 (JR.lexicalField this 'f_weaponProperties) l_scoreableInterface))))))
(JR.inheritStatics "MineCountedPickedUpLayerInterfaceFactory" "CountedPickedUpLayerInterfaceFactory")


(JR.classPackage "MineCountedPickedUpLayerInterfaceFactory" "org.allbinary.game.ag.layer.weapon.mine")

