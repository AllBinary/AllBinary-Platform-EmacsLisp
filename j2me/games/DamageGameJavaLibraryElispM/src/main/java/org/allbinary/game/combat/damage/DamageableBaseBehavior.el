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
;;;; package org.allbinary.game.combat.damage

(defclass DamageableBaseBehavior (JObject)
  ())

(JR.registerInterfaces (quote DamageableBaseBehavior) (quote (DamageableInterface )))

(defvar DamageableBaseBehavior.jcell_instance :jnone)
(defun DamageableBaseBehavior.jstatic_instance ()
  (when (eq DamageableBaseBehavior.jcell_instance :jnone) (setq DamageableBaseBehavior.jcell_instance nil) (setq DamageableBaseBehavior.jcell_instance (DamageableBaseBehavior.jnew_0)))
  DamageableBaseBehavior.jcell_instance)
(defun DamageableBaseBehavior.jset_instance (value) (setq DamageableBaseBehavior.jcell_instance value))
(gv-define-simple-setter DamageableBaseBehavior.jstatic_instance DamageableBaseBehavior.jset_instance)

(defun DamageableBaseBehavior.jnew_0 ()
  (let ((this (make-instance 'DamageableBaseBehavior)))
    (DamageableBaseBehavior.jinit_0 this)
    this))

(defun DamageableBaseBehavior.jinit_0 (this)
  this)

    
(defun DamageableBaseBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DamageableBaseBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this DamageableBaseBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this DamageableBaseBehavior) l_damage l_damageType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this DamageableBaseBehavior) l_damageType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 6000))))
(JR.inheritStatics "DamageableBaseBehavior" "DamageableInterface")


(JR.classPackage "DamageableBaseBehavior" "org.allbinary.game.combat.damage")

