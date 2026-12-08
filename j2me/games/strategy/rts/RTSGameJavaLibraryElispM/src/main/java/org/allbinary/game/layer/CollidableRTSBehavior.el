;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass CollidableRTSBehavior (CollidableDestroyableDamageableBehavior)
  ())

    
(defun CollidableRTSBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableRTSBehavior)))
    (CollidableRTSBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableRTSBehavior.jinit_1 (this l_collidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableBehavior" 1 this l_collidable) nil)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollidableRTSBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collidableInterfaceCompositeInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collidableInterfaceCompositeInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_collisionTypeFactory l_collisionType)
    (cl-block jreturn
        (setf l_collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf l_collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface) l_ownerLayer))
        (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_PICKUP))
            (progn
            nil)
            (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_COLLISION))
            (progn
            (cl-return-from jreturn (JR.superCall (quote CollidableDestroyableDamageableBehavior) (function jm_isCollision_2) this l_ownerLayer l_collidableInterfaceCompositeInterface)))
            (progn
            (if (or (or (or (<= (jm_getX2_0 l_collidableInterfaceCompositeInterface) (jm_getXP_0 l_ownerLayer)) (<= (jm_getY2_0 l_collidableInterfaceCompositeInterface) (jm_getYP_0 l_ownerLayer))) (>= (jm_getYP_0 l_collidableInterfaceCompositeInterface) (jm_getY2_0 l_ownerLayer))) (>= (jm_getXP_0 l_collidableInterfaceCompositeInterface) (jm_getX2_0 l_ownerLayer)))
                (progn
                (cl-return-from jreturn nil))
                (progn
                (cl-return-from jreturn t))))))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableRTSBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collidableInterfaceCompositeInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collidableInterfaceCompositeInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_collisionTypeFactory l_collisionType)
    (cl-block jreturn
        (setf l_collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf l_collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface) l_ownerLayer))
        (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_PICKUP))
            (progn
            nil)
            (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_COLLISION))
            (progn
            (JR.superCall (quote CollidableDestroyableDamageableBehavior) (function jm_collide_2) this l_ownerLayer l_collidableInterfaceCompositeInterface))
            (progn
            (jm_collideNone_2 this l_ownerLayer l_collidableInterfaceCompositeInterface))))))))

    
(unless (fboundp 'jm_collideNone_2) (cl-defgeneric jm_collideNone_2 (this p1 p2)))
(cl-defmethod jm_collideNone_2 ((this CollidableRTSBehavior) l_ownerLayer l_collidableInterface)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "CollidableRTSBehavior" "CollidableDestroyableDamageableBehavior")


(JR.classPackage "CollidableRTSBehavior" "org.allbinary.game.layer")

