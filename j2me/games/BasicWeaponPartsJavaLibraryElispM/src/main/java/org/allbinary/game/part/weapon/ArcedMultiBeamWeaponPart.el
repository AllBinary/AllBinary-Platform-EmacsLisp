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

(defclass ArcedMultiBeamWeaponPart (BasicWeaponPart)
  ((f_weaponLayerCircularStaticPool :initform nil)
   (f_total :initform 0)
   (f_TOTAL_ANGLE :initform 0)))

    
(defun ArcedMultiBeamWeaponPart.jnew_7 (l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_total l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ((this (make-instance 'ArcedMultiBeamWeaponPart)))
    (ArcedMultiBeamWeaponPart.jinit_7 this l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_total l_weaponProperties l_scoreableInterface l_relativeRelationship)
    this))

(defun ArcedMultiBeamWeaponPart.jinit_7 (this l_animationInterface l_sourceLayerInterface l_weaponLayerCircularStaticPool l_total l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicWeaponPart" 5 this l_animationInterface l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
    
    
    (setf (slot-value this 'f_TOTAL_ANGLE) (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE))) nil)
        (setf (JR.lexicalField this 'f_total) l_total)
        (setf (JR.lexicalField this 'f_weaponLayerCircularStaticPool) l_weaponLayerCircularStaticPool)))
  this)

    
(unless (fboundp 'jm_processScore_5) (cl-defgeneric jm_processScore_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processScore_5 ((this ArcedMultiBeamWeaponPart) l_allbinaryLayerManager l_angle l_otherAngle l_weaponProperties l_scoreableInterface)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager))) (and l_weaponProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'WeaponProperties) (not (JR.instanceOf l_weaponProperties 'WeaponProperties)))) (cl-call-next-method)
  (let (l_increment l_minAngle l_next l_weaponLayer l_index)
    (cl-block jreturn
        (setf l_increment (JR.i16 (JR.idiv (JR.i32 (- (JR.lexicalField this 'f_total) 1)) (JR.lexicalField this 'f_TOTAL_ANGLE))))
        (setf l_minAngle (JR.i16 (JR.i32 (- (JR.i32 l_angle) (ash (JR.i32 (* (JR.i32 l_increment) (JR.lexicalField this 'f_total))) (- (logand 1 31)))))))
        (setf l_next 0)
        (setf l_weaponLayer nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_total))
                (cl-block jcontinue
            (setf l_weaponLayer (jm_getInstanceWeaponLayer_8 (JR.lexicalField this 'f_weaponLayerCircularStaticPool) (jm_getOwnerLayerInterface_0 this) (jm_getX_0 (JR.lexicalField this 'f_relativeRelationship)) (jm_getY_0 (JR.lexicalField this 'f_relativeRelationship)) 0 (JR.i32 (+ l_minAngle l_increment)) (JR.i32 l_otherAngle) l_weaponProperties l_scoreableInterface))
            (jm_append_1 l_allbinaryLayerManager l_weaponLayer)
            (setf l_next (JR.i32 (+ l_next (JR.i32 l_increment)))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "ArcedMultiBeamWeaponPart" "BasicWeaponPart")


(JR.classPackage "ArcedMultiBeamWeaponPart" "org.allbinary.game.part.weapon")

