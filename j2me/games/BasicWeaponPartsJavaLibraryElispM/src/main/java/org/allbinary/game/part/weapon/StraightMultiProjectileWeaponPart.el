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

(defclass StraightMultiProjectileWeaponPart (BasicWeaponPart)
  ((f_weaponLayerCircularStaticPool :initform nil)
   (f_total :initform 0)
   (f_noDecimalTrigTable :initform nil)))

    
(defun StraightMultiProjectileWeaponPart.jm_createStraightMultiProjectileWeaponPart_2 (l_animationInterface l_weaponLayerCircularStaticPool)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StraightMultiProjectileWeaponPart.jnew_7 l_animationInterface (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER) l_weaponLayerCircularStaticPool 2 (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES) (NoScoreable.jm_getInstance_0) (RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP))))))

    
(defun StraightMultiProjectileWeaponPart.jnew_7 (l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_total l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ((this (make-instance 'StraightMultiProjectileWeaponPart)))
    (StraightMultiProjectileWeaponPart.jinit_7 this l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_total l_weaponProperties l_scoreableInterface l_relativeRelationship)
    this))

(defun StraightMultiProjectileWeaponPart.jinit_7 (this l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_total l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicWeaponPart" 5 this l_animationInterface l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
    
    
    (setf (slot-value this 'f_noDecimalTrigTable) (NoDecimalTrigTable.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_total) l_total)
        (setf (JR.lexicalField this 'f_weaponLayerCircularStaticPool) l_weaponLayerCircularStaticPool)))
  this)

    
(unless (fboundp 'jm_processScore_5) (cl-defgeneric jm_processScore_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processScore_5 ((this StraightMultiProjectileWeaponPart) l_allbinaryLayerManager l_angle l_otherAngle l_weaponProperties l_scoreableInterface)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager))) (and l_weaponProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'WeaponProperties) (not (JR.instanceOf l_weaponProperties 'WeaponProperties)))) (cl-call-next-method)
  (let (l_sourceLayerInterface l_reducedWidth l_halfWidth l_x l_y l_sine l_beamX l_cosine l_beamY l_weaponLayer l_increment l_next l_index)
    (cl-block jreturn
        (setf l_sourceLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_reducedWidth (JR.idiv (JR.i32 (* (jm_getWidth_0 l_sourceLayerInterface) 8)) 10))
        (setf l_halfWidth (ash l_reducedWidth (- (logand 1 31))))
        (setf l_x (jm_getX_0 (JR.lexicalField this 'f_relativeRelationship)))
        (setf l_y (jm_getY_0 (JR.lexicalField this 'f_relativeRelationship)))
        (setf l_sine 0)
        (setf l_beamX 0)
        (setf l_cosine 0)
        (setf l_beamY 0)
        (setf l_weaponLayer nil)
        (setf l_increment (JR.idiv l_reducedWidth (JR.i32 (- (JR.lexicalField this 'f_total) 1))))
        (setf l_next (JR.i32 (- l_halfWidth)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_total))
                (cl-block jcontinue
            (setf l_sine (JR.i64 (* (JR.i64 l_next) (jm_sin_1 (JR.lexicalField this 'f_noDecimalTrigTable) (JR.i32 l_angle)))))
            (setf l_beamX (JR.i32 (JR.ldiv l_sine (JR.i64 (slot-value (JR.lexicalField this 'f_noDecimalTrigTable) 'f_SCALE)))))
            (setf l_cosine (JR.i64 (* (JR.i64 l_next) (jm_cos_1 (JR.lexicalField this 'f_noDecimalTrigTable) (JR.i32 l_angle)))))
            (setf l_beamY (JR.i32 (- (JR.i32 (JR.ldiv l_cosine (JR.i64 (slot-value (JR.lexicalField this 'f_noDecimalTrigTable) 'f_SCALE)))))))
            (setf l_weaponLayer (jm_getInstanceWeaponLayer_8 (JR.lexicalField this 'f_weaponLayerCircularStaticPool) l_sourceLayerInterface (JR.i32 (+ l_x l_beamX)) (JR.i32 (+ l_y l_beamY)) 0 (JR.i32 l_angle) (JR.i32 l_otherAngle) l_weaponProperties l_scoreableInterface))
            (jm_append_1 l_allbinaryLayerManager l_weaponLayer)
            (setf l_next (JR.i32 (+ l_next l_increment))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "StraightMultiProjectileWeaponPart" "BasicWeaponPart")


(JR.classPackage "StraightMultiProjectileWeaponPart" "org.allbinary.game.part.weapon")

