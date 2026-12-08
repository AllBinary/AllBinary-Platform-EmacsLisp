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

(defclass CollidableCharacterBehavior (CollidableDestroyableDamageableBehavior)
  ())

    
(defun CollidableCharacterBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableCharacterBehavior)))
    (CollidableCharacterBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableCharacterBehavior.jinit_1 (this l_collidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableBehavior" 1 this l_collidable) nil)))
  this)

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableCharacterBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collidableInterfaceCompositeInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collidableInterfaceCompositeInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_collisionTypeFactory l_collisionType l_collidableDestroyableDamageableLayer)
    (cl-block jreturn
        (setf l_collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf l_collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface) l_ownerLayer))
        (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_PICKUP))
            (progn
            (setf l_collidableDestroyableDamageableLayer l_ownerLayer)
            (jm_doPickupLayer_1 (jm_getPickupBehavior_0 l_collidableDestroyableDamageableLayer) l_collidableInterfaceCompositeInterface))
            (progn
            (JR.superCall (quote CollidableDestroyableDamageableBehavior) (function jm_collide_2) this l_ownerLayer l_collidableInterfaceCompositeInterface)))))))

    
(unless (fboundp 'jm_collideInterface_2) (cl-defgeneric jm_collideInterface_2 (this p1 p2)))
(cl-defmethod jm_collideInterface_2 ((this CollidableCharacterBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this)))))
(JR.inheritStatics "CollidableCharacterBehavior" "CollidableDestroyableDamageableBehavior")


(JR.classPackage "CollidableCharacterBehavior" "org.allbinary.game.layer.special")

