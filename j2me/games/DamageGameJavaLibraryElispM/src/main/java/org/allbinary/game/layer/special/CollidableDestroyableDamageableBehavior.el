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
;;;; package org.allbinary.game.layer.special

(defclass CollidableDestroyableDamageableBehavior (CollidableBaseBehavior)
  ((f_damageUtil :initform nil)))

    
(defun CollidableDestroyableDamageableBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableDestroyableDamageableBehavior)))
    (CollidableDestroyableDamageableBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableDestroyableDamageableBehavior.jinit_1 (this l_collidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableBaseBehavior" 1 this l_collidable)
    (setf (slot-value this 'f_damageUtil) (DamageUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollidableDestroyableDamageableBehavior) l_ownerLayer l_collisionLayer)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collisionLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collisionLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (not (eq (aref (jm_getGroupInterface_0 l_ownerLayer) 0) (aref (jm_getGroupInterface_0 l_collisionLayer) 0)))
            (progn
            (cl-return-from jreturn (JR.superCall (quote CollidableBaseBehavior) (function jm_isCollision_2) this l_ownerLayer l_collisionLayer))))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableDestroyableDamageableBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collidableInterfaceCompositeInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collidableInterfaceCompositeInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_ownerCollidableDestroyableDamageableLayer l_collidableDestroyableDamageableLayer)
    (cl-block jreturn
        (setf l_ownerCollidableDestroyableDamageableLayer l_ownerLayer)
        (setf l_collidableDestroyableDamageableLayer l_collidableInterfaceCompositeInterface)
        (jm_damage_2 l_ownerCollidableDestroyableDamageableLayer (jm_getDamage_1 l_collidableDestroyableDamageableLayer 0) 0)))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (cl-defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(cl-defmethod jm_isCollisionInterface_2 ((this CollidableDestroyableDamageableBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_collideInterface_2) (cl-defgeneric jm_collideInterface_2 (this p1 p2)))
(cl-defmethod jm_collideInterface_2 ((this CollidableDestroyableDamageableBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)))))
(JR.inheritStatics "CollidableDestroyableDamageableBehavior" "CollidableBaseBehavior")


(JR.classPackage "CollidableDestroyableDamageableBehavior" "org.allbinary.game.layer.special")

