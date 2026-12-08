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

(defclass BasicWeaponPart (JObject)
  ((f_animationInterface :initform nil)
   (f_ownerLayerInterface :initform nil)
   (f_weaponProperties :initform nil)
   (f_scoreableInterface :initform nil)
   (f_relativeRelationship :initform nil)))

(JR.registerInterfaces (quote BasicWeaponPart) (quote (PartInterface SalvoInterface )))

(defvar BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART :jnone)
(defun BasicWeaponPart.jstatic_NULL_BASIC_WEAPON_PART ()
  (when (eq BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART :jnone) (setq BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART nil) (setq BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART (BasicWeaponPart.jm_createBasicWeaponPart_1 (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))))
  BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART)
(defun BasicWeaponPart.jset_NULL_BASIC_WEAPON_PART (value) (setq BasicWeaponPart.jcell_NULL_BASIC_WEAPON_PART value))
(gv-define-simple-setter BasicWeaponPart.jstatic_NULL_BASIC_WEAPON_PART BasicWeaponPart.jset_NULL_BASIC_WEAPON_PART)

    
(defun BasicWeaponPart.jm_createBasicWeaponPart_1 (l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicWeaponPart.jnew_5 l_animationInterface (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER) (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES) (NoScoreable.jm_getInstance_0) (RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP))))))

    
(defun BasicWeaponPart.jnew_5 (l_animationInterface l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ((this (make-instance 'BasicWeaponPart)))
    (BasicWeaponPart.jinit_5 this l_animationInterface l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
    this))

(defun BasicWeaponPart.jinit_5 (this l_animationInterface l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
    (setf (slot-value this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    (setf (slot-value this 'f_ownerLayerInterface) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    (setf (slot-value this 'f_weaponProperties) (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES))
    (setf (slot-value this 'f_scoreableInterface) (NoScoreable.jm_getInstance_0))
    (setf (slot-value this 'f_relativeRelationship) (RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP))
  (let ()
    (cl-block jreturn
        (jm_init_4 this l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
        (jm_setAnimationInterface_1 this l_animationInterface)))
  this)

    
(unless (fboundp 'jm_init_4) (cl-defgeneric jm_init_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_init_4 ((this BasicWeaponPart) l_sourceLayerInterface l_weaponProperties l_scoreableInterface l_relativeRelationship)
  (let ()
    (cl-block jreturn
        (jm_setOwnerLayerInterface_1 this l_sourceLayerInterface)
        (jm_setWeaponProperties_1 this l_weaponProperties)
        (setf (JR.lexicalField this 'f_scoreableInterface) l_scoreableInterface)
        (setf (JR.lexicalField this 'f_relativeRelationship) l_relativeRelationship))))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this BasicWeaponPart) l_allbinaryLayerManager l_angle l_otherAngle)
  (let ()
    (cl-block jreturn
        (jm_processScore_5 this l_allbinaryLayerManager l_angle l_otherAngle (jm_getWeaponProperties_0 this) (JR.lexicalField this 'f_scoreableInterface)))))

    
(unless (fboundp 'jm_processScore_5) (cl-defgeneric jm_processScore_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processScore_5 ((this BasicWeaponPart) l_allbinaryLayerManager l_angle l_otherAngle l_weaponProperties l_scoreableInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getOwnerLayerInterface_0) (cl-defgeneric jm_getOwnerLayerInterface_0 (this)))
(cl-defmethod jm_getOwnerLayerInterface_0 ((this BasicWeaponPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ownerLayerInterface)))))

    
(unless (fboundp 'jm_setOwnerLayerInterface_1) (cl-defgeneric jm_setOwnerLayerInterface_1 (this p1)))
(cl-defmethod jm_setOwnerLayerInterface_1 ((this BasicWeaponPart) l_ownerLayerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerLayerInterface) l_ownerLayerInterface))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this BasicWeaponPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (cl-defgeneric jm_setAnimationInterface_1 (this p1)))
(cl-defmethod jm_setAnimationInterface_1 ((this BasicWeaponPart) l_animationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BasicWeaponPart) l_graphics)
  (let (l_viewPosition l_viewX l_viewY)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 (jm_getOwnerLayerInterface_0 this)))
        (setf l_viewX (jm_getX_0 l_viewPosition))
        (setf l_viewY (jm_getY_0 l_viewPosition))
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics l_viewX l_viewY))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this BasicWeaponPart) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getWeaponProperties_0) (cl-defgeneric jm_getWeaponProperties_0 (this)))
(cl-defmethod jm_getWeaponProperties_0 ((this BasicWeaponPart))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_weaponProperties)))))

    
(unless (fboundp 'jm_setWeaponProperties_1) (cl-defgeneric jm_setWeaponProperties_1 (this p1)))
(cl-defmethod jm_setWeaponProperties_1 ((this BasicWeaponPart) l_weaponProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_weaponProperties) l_weaponProperties))))
(JR.inheritStatics "BasicWeaponPart" "PartInterface")
(JR.inheritStatics "BasicWeaponPart" "SalvoInterface")


(JR.classPackage "BasicWeaponPart" "org.allbinary.game.part.weapon")

