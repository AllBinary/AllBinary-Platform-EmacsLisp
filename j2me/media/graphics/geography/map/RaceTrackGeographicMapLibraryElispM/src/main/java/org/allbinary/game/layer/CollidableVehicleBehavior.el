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
;;;; package org.allbinary.game.layer

(defclass CollidableVehicleBehavior (CollidableDestroyableDamageableBehavior)
  ((f_totalImpactVelocity :initform 0)
   (f_halfImpactVelocityX :initform 0)
   (f_halfImpactVelocityY :initform 0)))

    
(defun CollidableVehicleBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableVehicleBehavior)))
    (CollidableVehicleBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableVehicleBehavior.jinit_1 (this l_collidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableBehavior" 1 this l_collidable)
    (setf (slot-value this 'f_totalImpactVelocity) 0)
    
     nil)))
  this)

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableVehicleBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collidableInterfaceCompositeInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collidableInterfaceCompositeInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_collisionTypeFactory l_collisionType l_collidableDestroyableDamageableLayer)
    (cl-block jreturn
        (setf l_collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf l_collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface) l_ownerLayer))
        (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_PICKUP))
            (progn
            (setf l_collidableDestroyableDamageableLayer l_ownerLayer)
            (jm_doPickupLayer_1 (jm_getPickupBehavior_0 l_collidableDestroyableDamageableLayer) l_collidableInterfaceCompositeInterface))
            (if (eq l_collisionType (slot-value l_collisionTypeFactory 'f_COLLISION))
            (progn
            (JR.superCall (quote CollidableDestroyableDamageableBehavior) (function jm_collide_2) this l_ownerLayer l_collidableInterfaceCompositeInterface))
            (progn
            (jm_collideVehicle_2 this l_ownerLayer l_collidableInterfaceCompositeInterface))))))))

    
(unless (fboundp 'jm_collideInterface_2) (cl-defgeneric jm_collideInterface_2 (this p1 p2)))
(cl-defmethod jm_collideInterface_2 ((this CollidableVehicleBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 "Don't Use Interface Version It Is Slower" this)))))

    
(unless (fboundp 'jm_collideVehicle_2) (cl-defgeneric jm_collideVehicle_2 (this p1 p2)))
(cl-defmethod jm_collideVehicle_2 ((this CollidableVehicleBehavior) l_ownerLayer l_vehiclePropertiesCompositeInterface)
  (let (l_ownerVehicleLayerInterface l_ownerVehicleProperties l_vehicleProperties l_impactVelocityX l_impactVelocityY)
    (cl-block jreturn
        (setf l_ownerVehicleLayerInterface l_ownerLayer)
        (setf l_ownerVehicleProperties (jm_getVehicleProperties_0 l_ownerVehicleLayerInterface))
        (setf l_vehicleProperties (jm_getVehicleProperties_0 l_vehiclePropertiesCompositeInterface))
        (setf l_impactVelocityX (JR.i32 (- (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 l_ownerVehicleProperties))) (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 l_vehicleProperties))))))
        (setf l_impactVelocityY (JR.i32 (- (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 l_ownerVehicleProperties))) (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 l_vehicleProperties))))))
        (if (/= l_impactVelocityX 0)
            (progn
            (setf (JR.lexicalField this 'f_halfImpactVelocityX) (ash l_impactVelocityX (- (logand 1 63))))
            (jm_addlong_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 l_ownerVehicleProperties)) (JR.lexicalField this 'f_halfImpactVelocityX))
            (jm_addlong_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 l_vehicleProperties)) (JR.lexicalField this 'f_halfImpactVelocityX)))
            (progn
            nil))
        (if (/= l_impactVelocityY 0)
            (progn
            (setf (JR.lexicalField this 'f_halfImpactVelocityY) (ash l_impactVelocityY (- (logand 1 63))))
            (jm_addlong_1 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 l_ownerVehicleProperties)) (JR.lexicalField this 'f_halfImpactVelocityY))
            (jm_addlong_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 l_vehicleProperties)) (JR.lexicalField this 'f_halfImpactVelocityY)))
            (progn
            nil))
        (jm_collideFriction_1 this l_ownerVehicleLayerInterface)
        (jm_collideFriction_1 this l_vehiclePropertiesCompositeInterface)
        (setf (JR.lexicalField this 'f_totalImpactVelocity) (JR.i64 (+ l_impactVelocityX l_impactVelocityY))))))

    
(unless (fboundp 'jm_collideFriction_1) (cl-defgeneric jm_collideFriction_1 (this p1)))
(cl-defmethod jm_collideFriction_1 ((this CollidableVehicleBehavior) l_vehiclePropertiesCompositeInterface)
  (let (l_vehicleFrictionProperties)
    (cl-block jreturn
        (setf l_vehicleFrictionProperties (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 l_vehiclePropertiesCompositeInterface)))
        (jm_friction_2 (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 l_vehiclePropertiesCompositeInterface)) (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 l_vehiclePropertiesCompositeInterface)) (jm_getCrashFrictionNominator_0 l_vehicleFrictionProperties)))))
(JR.inheritStatics "CollidableVehicleBehavior" "CollidableDestroyableDamageableBehavior")


(JR.classPackage "CollidableVehicleBehavior" "org.allbinary.game.layer")

