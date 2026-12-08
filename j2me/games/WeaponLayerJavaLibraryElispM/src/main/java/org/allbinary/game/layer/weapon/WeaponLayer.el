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

(defclass WeaponLayer (MultiPlayerGameLayer)
  ((f_animationInterface :initform nil)
   (f_initAnimationInterface :initform nil)
   (f_destroyedAnimationInterface :initform nil)
   (f_sourceLayerInterface :initform nil)
   (f_totalDamage :initform 0)
   (f_initDamage :initform 0)
   (f_destroyed :initform nil)
   (f_scoreableInterface :initform nil)
   (f_movement :initform nil)
   (f_weaponProperties :initform nil)
   (f_multiPlayerType :initform 0)
   (f_collidableWeaponBehavior :initform nil)))

(JR.registerInterfaces (quote WeaponLayer) (quote (TickableInterface )))

    
(defun WeaponLayer.jnew_8 (l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition)
  (let ((this (make-instance 'WeaponLayer)))
    (WeaponLayer.jinit_8 this l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition)
    this))

(defun WeaponLayer.jinit_8 (this l_name l_remoteInfo l_multiPlayerType l_movement l_animationInterface l_destroyedAnimationInterface l_rectangle l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MultiPlayerGameLayer" 5 this l_remoteInfo (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY) l_name l_rectangle l_viewPosition)
    (setf (slot-value this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    
    
    (setf (slot-value this 'f_sourceLayerInterface) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    
    
    (setf (slot-value this 'f_destroyed) t)
    (setf (slot-value this 'f_scoreableInterface) (NoScoreable.jm_getInstance_0))
    
    (setf (slot-value this 'f_weaponProperties) (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES))
    
    (setf (slot-value this 'f_collidableWeaponBehavior) (CollidableWeaponBehavior.jm_getNullInstance_0)) nil)
        (setf (JR.lexicalField this 'f_initAnimationInterface) l_animationInterface)
        (jm_setAnimationInterface_1 this l_animationInterface)
        (setf (JR.lexicalField this 'f_destroyedAnimationInterface) l_destroyedAnimationInterface)
        (setf (JR.lexicalField this 'f_movement) l_movement)
        (setf (JR.lexicalField this 'f_multiPlayerType) l_multiPlayerType)))
  this)

    
(unless (fboundp 'jm_setCollidableInferface_1) (cl-defgeneric jm_setCollidableInferface_1 (this p1)))
(cl-defmethod jm_setCollidableInferface_1 ((this WeaponLayer) l_collidableInferface)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_setCollidableInferface_1) this l_collidableInferface)
        (setf (JR.lexicalField this 'f_collidableWeaponBehavior) (jm_getCollidableInferface_0 this)))))

    
(unless (fboundp 'jm_initXYZ_3) (cl-defgeneric jm_initXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_initXYZ_3 ((this WeaponLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) l_x)
        (setf (JR.lexicalField this 'f_y) l_y)
        (setf (JR.lexicalField this 'f_z) l_z))))

    
(unless (fboundp 'jm_init_5) (cl-defgeneric jm_init_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_init_5 ((this WeaponLayer) l_sourceLayerInterface l_angle l_otherAngle l_weaponProperties l_scoreable)
  (let ()
    (cl-block jreturn
        (jm_setWeaponPropertiesP_1 this l_weaponProperties)
        (jm_setReadyForExplosion_1 this nil)
        (jm_setAnimationInterface_1 this (jm_getInitAnimationInterfaceP_0 this))
        (jm_setOwnerLayerInterface_1 this l_sourceLayerInterface)
        (jm_init_1 (JR.lexicalField this 'f_collidableWeaponBehavior) l_sourceLayerInterface)
        (jm_setGroupInterfaces_0 this)
        (if (not (null l_scoreable))
            (progn
            (setf (JR.lexicalField this 'f_scoreableInterface) l_scoreable)))
        (setf (JR.lexicalField this 'f_totalDamage) 0)
        (setf (JR.lexicalField this 'f_initDamage) (jm_getDamage_0 l_weaponProperties))
        (jm_setDestroyed_1 this nil)
        (jm_init_3 (JR.lexicalField this 'f_movement) (jm_getSpeed_0 l_weaponProperties) l_angle l_otherAngle))))

    
(unless (fboundp 'jm_setGroupInterfaces_0) (cl-defgeneric jm_setGroupInterfaces_0 (this)))
(cl-defmethod jm_setGroupInterfaces_0 ((this WeaponLayer))
  (let (l_basicGroupFactory)
    (cl-block jreturn
        (setf l_basicGroupFactory (BasicGroupFactory.jm_getInstance_0))
        (if (eq (aref (jm_getGroupInterface_0 (JR.lexicalField this 'f_sourceLayerInterface)) 0) (slot-value l_basicGroupFactory 'f_ENEMY))
            (progn
            (jm_setGroupInterface_1 this (slot-value l_basicGroupFactory 'f_ENEMY_ARRAY)))
            (progn
            (jm_setGroupInterface_1 this (jm_getGroupInterface_0 (JR.lexicalField this 'f_sourceLayerInterface))))))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this WeaponLayer) l_allBinaryLayerManager)
  (let (l_collidableWeaponBehavior l_indexedAnimationInterface l_currentFrame)
    (cl-block jreturn
        (if (and (jm_isExhausted_0 this) (not (jm_isDestroyed_0 this)))
            (progn
            (if (jm_isReadyForExplosion_0 this)
                (progn
                (setf l_indexedAnimationInterface (jm_getAnimationInterface_0 this))
                (setf l_currentFrame (jm_getFrame_0 l_indexedAnimationInterface))
                (if (< l_currentFrame (JR.i32 (- (jm_getAnimationSize_0 l_indexedAnimationInterface) 1)))
                    (progn
                    (jm_nextFrame_0 l_indexedAnimationInterface))
                    (progn
                    (jm_setDestroyed_1 this t))))
                (progn
                (setf l_collidableWeaponBehavior (jm_getCollidableInferface_0 this))
                (if (jm_isCollided_0 l_collidableWeaponBehavior)
                    (progn
                    (jm_setAnimationInterface_1 this (JR.lexicalField this 'f_destroyedAnimationInterface))
                    (jm_stop_0 (jm_getMovement_0 this))
                    (jm_setReadyForExplosion_1 this t))
                    (progn
                    (jm_setDestroyed_1 this t)))))))
        (jm_process_1 (JR.lexicalField this 'f_movement) this)
        (setf (JR.lexicalField this 'f_totalDamage) (JR.i32 (+ (JR.lexicalField this 'f_totalDamage) (JR.i32 (jm_getDissipation_0 (JR.lexicalField this 'f_weaponProperties)))))))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_destroyed)))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this WeaponLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalDamage) (JR.i32 (+ (JR.lexicalField this 'f_totalDamage) (JR.i32 (* l_damage l_damage))))))))

    
(unless (fboundp 'jm_givePoints_1) (cl-defgeneric jm_givePoints_1 (this p1)))
(cl-defmethod jm_givePoints_1 ((this WeaponLayer) l_total)
  (let ()
    (cl-block jreturn
        (jm_addPoints_1 (JR.lexicalField this 'f_scoreableInterface) (JR.i32 (* (jm_getCompetitionValue_0 (GameConfigurationUtil.jm_getInstance_0)) l_total))))))

    
(unless (fboundp 'jm_isExhausted_0) (cl-defgeneric jm_isExhausted_0 (this)))
(cl-defmethod jm_isExhausted_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (if (or (> (JR.lexicalField this 'f_totalDamage) (jm_getInitDamage_0 this)) (< (JR.lexicalField this 'f_totalDamage) 0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this WeaponLayer) l_damageType)
  (let (l_total)
    (cl-block jreturn
        (if (not (jm_isExhausted_0 this))
            (progn
            (setf l_total (JR.i32 (- (jm_getInitDamage_0 this) (JR.lexicalField this 'f_totalDamage))))
            (jm_givePoints_1 this l_total)
            (cl-return-from jreturn l_total)))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this WeaponLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_destroyed) l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (setf (JR.lexicalField this 'f_scoreableInterface) (NoScoreable.jm_getInstance_0))
            (jm_add_1 (DestroyedLayerProcessor.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_getInitDamage_0) (cl-defgeneric jm_getInitDamage_0 (this)))
(cl-defmethod jm_getInitDamage_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initDamage)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (cl-defgeneric jm_setAnimationInterface_1 (this p1)))
(cl-defmethod jm_setAnimationInterface_1 ((this WeaponLayer) l_animationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_getInitAnimationInterfaceP_0) (cl-defgeneric jm_getInitAnimationInterfaceP_0 (this)))
(cl-defmethod jm_getInitAnimationInterfaceP_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initAnimationInterface)))))

    
(unless (fboundp 'jm_setInitAnimationInterfaceP_1) (cl-defgeneric jm_setInitAnimationInterfaceP_1 (this p1)))
(cl-defmethod jm_setInitAnimationInterfaceP_1 ((this WeaponLayer) l_initAnimationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initAnimationInterface) l_initAnimationInterface))))

    
(unless (fboundp 'jm_getDestroyedAnimationInterface_0) (cl-defgeneric jm_getDestroyedAnimationInterface_0 (this)))
(cl-defmethod jm_getDestroyedAnimationInterface_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_destroyedAnimationInterface)))))

    
(unless (fboundp 'jm_getOwnerLayerInterface_0) (cl-defgeneric jm_getOwnerLayerInterface_0 (this)))
(cl-defmethod jm_getOwnerLayerInterface_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sourceLayerInterface)))))

    
(unless (fboundp 'jm_setOwnerLayerInterface_1) (cl-defgeneric jm_setOwnerLayerInterface_1 (this p1)))
(cl-defmethod jm_setOwnerLayerInterface_1 ((this WeaponLayer) l_sourceLayerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sourceLayerInterface) l_sourceLayerInterface))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this WeaponLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_viewPosition)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (- (jm_getX_0 l_viewPosition) (jm_getHalfWidth_0 this))) (JR.i32 (- (jm_getY_0 l_viewPosition) (jm_getHalfHeight_0 this))))))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this WeaponLayer) l_graphics)
  (let (l_viewPosition)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.i32 (- (jm_getX_0 l_viewPosition) (jm_getHalfWidth_0 this))) (JR.i32 (- (jm_getY_0 l_viewPosition) (jm_getHalfHeight_0 this))) (JR.i32 (- (jm_getZ_0 l_viewPosition) (jm_getHalfDepth_0 this)))))))

    
(unless (fboundp 'jm_getMovement_0) (cl-defgeneric jm_getMovement_0 (this)))
(cl-defmethod jm_getMovement_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_movement)))))

    
(unless (fboundp 'jm_setMovement_1) (cl-defgeneric jm_setMovement_1 (this p1)))
(cl-defmethod jm_setMovement_1 ((this WeaponLayer) l_movement)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_movement) l_movement))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WeaponLayer.jm_getStaticType_0)))))

    
(defun WeaponLayer.jm_getStaticType_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getMultiPlayerType_0) (cl-defgeneric jm_getMultiPlayerType_0 (this)))
(cl-defmethod jm_getMultiPlayerType_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_multiPlayerType)))))

    
(unless (fboundp 'jm_setWeaponPropertiesP_1) (cl-defgeneric jm_setWeaponPropertiesP_1 (this p1)))
(cl-defmethod jm_setWeaponPropertiesP_1 ((this WeaponLayer) l_weaponProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_weaponProperties) l_weaponProperties))))

    
(unless (fboundp 'jm_getWeaponPropertiesP_0) (cl-defgeneric jm_getWeaponPropertiesP_0 (this)))
(cl-defmethod jm_getWeaponPropertiesP_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_weaponProperties)))))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (cl-defgeneric jm_implmentsTickableInterface_0 (this)))
(cl-defmethod jm_implmentsTickableInterface_0 ((this WeaponLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this WeaponLayer) l_gl)
  (let ()
    (cl-block jreturn
        (jm_set_1 (JR.lexicalField this 'f_initAnimationInterface) l_gl))))
(JR.inheritStatics "WeaponLayer" "MultiPlayerGameLayer")
(JR.inheritStatics "WeaponLayer" "TickableInterface")


(JR.classPackage "WeaponLayer" "org.allbinary.game.layer.weapon")

