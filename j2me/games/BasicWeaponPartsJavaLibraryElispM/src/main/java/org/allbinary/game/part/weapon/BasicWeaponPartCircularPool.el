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

(defclass BasicWeaponPartCircularPool (JObject)
  ((f_basicWeaponPart :initform nil)))

(defvar BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL :jnone)
(defun BasicWeaponPartCircularPool.jstatic_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL ()
  (when (eq BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL :jnone) (setq BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL nil) (setq BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL (BasicWeaponPartCircularPool.jnew_0)))
  BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL)
(defun BasicWeaponPartCircularPool.jset_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL (value) (setq BasicWeaponPartCircularPool.jcell_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL value))
(gv-define-simple-setter BasicWeaponPartCircularPool.jstatic_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL BasicWeaponPartCircularPool.jset_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL)

(defun BasicWeaponPartCircularPool.jnew_0 ()
  (let ((this (make-instance 'BasicWeaponPartCircularPool)))
    (BasicWeaponPartCircularPool.jinit_0 this)
    this))

(defun BasicWeaponPartCircularPool.jinit_0 (this)
    (setf (slot-value this 'f_basicWeaponPart) (BasicWeaponPart.jstatic_NULL_BASIC_WEAPON_PART))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BasicWeaponPartCircularPool) l_basicWeaponPartFactoryInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicWeaponPart) (jm_getInstance_0 l_basicWeaponPartFactoryInterface)))))

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this BasicWeaponPartCircularPool) l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ()
    (cl-block jreturn
        (jm_init_4 (JR.lexicalField this 'f_basicWeaponPart) l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
        (cl-return-from jreturn (JR.lexicalField this 'f_basicWeaponPart)))))


(JR.classPackage "BasicWeaponPartCircularPool" "org.allbinary.game.part.weapon")

