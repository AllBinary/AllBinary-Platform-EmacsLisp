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
;;;; package org.allbinary.game.combat

(defclass CombatBaseBehavior (JObject)
  ((f_damageableBaseBehavior :initform nil)
   (f_destroyableBaseBehavior :initform nil)
   (f_readyForExplosion :initform nil)))

(defvar CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR :jnone)
(defun CombatBaseBehavior.jstatic_NULL_COMBAT_BEHAVIOR ()
  (when (eq CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR :jnone) (setq CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR nil) (setq CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR (CombatBaseBehavior.jnew_2 (DamageableBaseBehavior.jm_getInstance_0) (DestroyableBaseBehavior.jm_getInstance_0))))
  CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR)
(defun CombatBaseBehavior.jset_NULL_COMBAT_BEHAVIOR (value) (setq CombatBaseBehavior.jcell_NULL_COMBAT_BEHAVIOR value))
(gv-define-simple-setter CombatBaseBehavior.jstatic_NULL_COMBAT_BEHAVIOR CombatBaseBehavior.jset_NULL_COMBAT_BEHAVIOR)

    
(defun CombatBaseBehavior.jnew_2 (l_damageableBaseBehavior l_destroyableBaseBehavior)
  (let ((this (make-instance 'CombatBaseBehavior)))
    (CombatBaseBehavior.jinit_2 this l_damageableBaseBehavior l_destroyableBaseBehavior)
    this))

(defun CombatBaseBehavior.jinit_2 (this l_damageableBaseBehavior l_destroyableBaseBehavior)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_damageableBaseBehavior) l_damageableBaseBehavior)
        (setf (JR.lexicalField this 'f_destroyableBaseBehavior) l_destroyableBaseBehavior)))
  this)

    
(unless (fboundp 'jm_getDamageableBaseBehavior_0) (cl-defgeneric jm_getDamageableBaseBehavior_0 (this)))
(cl-defmethod jm_getDamageableBaseBehavior_0 ((this CombatBaseBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_damageableBaseBehavior)))))

    
(unless (fboundp 'jm_getDestroyableBaseBehavior_0) (cl-defgeneric jm_getDestroyableBaseBehavior_0 (this)))
(cl-defmethod jm_getDestroyableBaseBehavior_0 ((this CombatBaseBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_destroyableBaseBehavior)))))

    
(unless (fboundp 'jm_isReadyForExplosion_0) (cl-defgeneric jm_isReadyForExplosion_0 (this)))
(cl-defmethod jm_isReadyForExplosion_0 ((this CombatBaseBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_readyForExplosion)))))

    
(unless (fboundp 'jm_setReadyForExplosion_1) (cl-defgeneric jm_setReadyForExplosion_1 (this p1)))
(cl-defmethod jm_setReadyForExplosion_1 ((this CombatBaseBehavior) l_readyForExplosion)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_readyForExplosion) l_readyForExplosion))))


(JR.classPackage "CombatBaseBehavior" "org.allbinary.game.combat")

