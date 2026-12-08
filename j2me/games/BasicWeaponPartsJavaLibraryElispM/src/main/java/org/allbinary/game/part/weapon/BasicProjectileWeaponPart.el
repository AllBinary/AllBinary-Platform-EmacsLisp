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
;;;; package org.allbinary.game.part.weapon

(defclass BasicProjectileWeaponPart (BasicWeaponPart)
  ((f_weaponLayerCircularStaticPool :initform nil)))

    
(defun BasicProjectileWeaponPart.jm_createBasicProjectileWeaponPart_2 (l_animationInterface l_weaponLayerCircularStaticPool)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicProjectileWeaponPart.jnew_6 l_animationInterface (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER) l_weaponLayerCircularStaticPool (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES) (NoScoreable.jm_getInstance_0) (RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP))))))

    
(defun BasicProjectileWeaponPart.jnew_6 (l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ((this (make-instance 'BasicProjectileWeaponPart)))
    (BasicProjectileWeaponPart.jinit_6 this l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_weaponProperties l_scoreableInterface l_relativeRelationship)
    this))

(defun BasicProjectileWeaponPart.jinit_6 (this l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicWeaponPart" 5 this l_animationInterface l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
     nil)
        (setf (JR.lexicalField this 'f_weaponLayerCircularStaticPool) l_weaponLayerCircularStaticPool)))
  this)

    
(unless (fboundp 'jm_processScore_5) (cl-defgeneric jm_processScore_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processScore_5 ((this BasicProjectileWeaponPart) l_allbinaryLayerManager l_angle l_otherAngle l_weaponProperties l_scoreableInterface)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager))) (and l_weaponProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'WeaponProperties) (not (JR.instanceOf l_weaponProperties 'WeaponProperties)))) (cl-call-next-method)
  (let (l_weaponLayer)
    (cl-block jreturn
        (setf l_weaponLayer (jm_getInstanceWeaponLayer_8 (JR.lexicalField this 'f_weaponLayerCircularStaticPool) (jm_getOwnerLayerInterface_0 this) (jm_getX_0 (JR.lexicalField this 'f_relativeRelationship)) (jm_getY_0 (JR.lexicalField this 'f_relativeRelationship)) (jm_getZ_0 (JR.lexicalField this 'f_relativeRelationship)) (JR.i32 l_angle) (JR.i32 l_otherAngle) l_weaponProperties l_scoreableInterface))
        (jm_append_1 l_allbinaryLayerManager l_weaponLayer)))))
(JR.inheritStatics "BasicProjectileWeaponPart" "BasicWeaponPart")


(JR.classPackage "BasicProjectileWeaponPart" "org.allbinary.game.part.weapon")

