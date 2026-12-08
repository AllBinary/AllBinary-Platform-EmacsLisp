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

(defclass CollidableWeaponBehavior (CollidableDestroyableDamageableBehavior)
  ((f_collided :initform nil)
   (f_collisionHelper :initform nil)))

(defvar CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR :jnone)
(defun CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR ()
  (when (eq CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR :jnone) (setq CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR nil) (setq CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR)
(defun CollidableWeaponBehavior.jset_NULL_COLLIDABLE_WEAPON_BEHAVIOR (value) (setq CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR value))
(gv-define-simple-setter CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR CollidableWeaponBehavior.jset_NULL_COLLIDABLE_WEAPON_BEHAVIOR)

    
(defun CollidableWeaponBehavior.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR) (CollidableWeaponBehavior.jnew_1 nil))))
        (cl-return-from jreturn (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR)))))

    
(defun CollidableWeaponBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableWeaponBehavior)))
    (CollidableWeaponBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableWeaponBehavior.jinit_1 (this l_collidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableBehavior" 1 this l_collidable)
    
     nil)
        (jm_setCollided_1 this nil)
        (jm_setCollidable_1 this t)
        (setf (JR.lexicalField this 'f_collisionHelper) (CollidableHelperFactory.jm_getInstance_0))))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this CollidableWeaponBehavior) l_sourceLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_setCollided_1 this nil)
        (jm_setOwnerLayerInterface_1 (JR.lexicalField this 'f_collisionHelper) l_sourceLayerInterface))))

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollidableWeaponBehavior) l_ownerLayer l_collisionLayer)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collisionLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collisionLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isCollidable_1 (JR.lexicalField this 'f_collisionHelper) l_collisionLayer)
            (progn
            (if (not (eq (aref (jm_getGroupInterface_0 l_ownerLayer) 0) (aref (jm_getGroupInterface_0 l_collisionLayer) 0)))
                (progn
                (cl-return-from jreturn (JR.superCall (quote CollidableDestroyableDamageableBehavior) (function jm_isCollision_2) this l_ownerLayer l_collisionLayer))))))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableWeaponBehavior) l_ownerLayer l_collisionLayer)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collisionLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collisionLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CollidableDestroyableDamageableBehavior) (function jm_collide_2) this l_ownerLayer l_collisionLayer)
        (setf (JR.lexicalField this 'f_collided) t)))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (cl-defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(cl-defmethod jm_isCollisionInterface_2 ((this CollidableWeaponBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_layerInterface)
    (cl-block jreturn
        (if (jm_isCollidable_1 (JR.lexicalField this 'f_collisionHelper) l_collidableInterfaceCompositeInterface)
            (progn
            (setf l_layerInterface l_collidableInterfaceCompositeInterface)
            (if (not (eq (aref (jm_getGroupInterface_0 l_ownerLayer) 0) (aref (jm_getGroupInterface_0 l_layerInterface) 0)))
                (progn
                (if (jm_isCollision_2 (JR.lexicalField this 'f_layerCollisionUtil) l_ownerLayer l_layerInterface)
                    (progn
                    (cl-return-from jreturn t)))))))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_collideInterface_2) (cl-defgeneric jm_collideInterface_2 (this p1 p2)))
(cl-defmethod jm_collideInterface_2 ((this CollidableWeaponBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_ownerDamageableInterface l_damageableInterface)
    (cl-block jreturn
        (setf l_ownerDamageableInterface l_ownerLayer)
        (setf l_damageableInterface l_collidableInterfaceCompositeInterface)
        (jm_process_2 (JR.lexicalField this 'f_damageUtil) l_ownerDamageableInterface l_damageableInterface)
        (setf (JR.lexicalField this 'f_collided) t)))))

    
(unless (fboundp 'jm_getCollisionTypeWith_1) (cl-defgeneric jm_getCollisionTypeWith_1 (this p1)))
(cl-defmethod jm_getCollisionTypeWith_1 ((this CollidableWeaponBehavior) l_layerInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (CollisionTypeFactory.jm_getInstance_0) 'f_COLLISION)))))

    
(unless (fboundp 'jm_isCollided_0) (cl-defgeneric jm_isCollided_0 (this)))
(cl-defmethod jm_isCollided_0 ((this CollidableWeaponBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_collided)))))

    
(unless (fboundp 'jm_setCollided_1) (cl-defgeneric jm_setCollided_1 (this p1)))
(cl-defmethod jm_setCollided_1 ((this CollidableWeaponBehavior) l_collided)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_collided) l_collided))))
(JR.inheritStatics "CollidableWeaponBehavior" "CollidableDestroyableDamageableBehavior")


(JR.classPackage "CollidableWeaponBehavior" "org.allbinary.game.layer.weapon")

