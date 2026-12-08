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

(defclass DamageableInterface (JObject)
  ())

(JR.registerInterfaces (quote DamageableInterface) (quote (NamedInterface )))

(defun DamageableInterface.jnew_0 ()
  (let ((this (make-instance 'DamageableInterface)))
    (DamageableInterface.jinit_0 this)
    this))

(defun DamageableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this DamageableInterface) l_damage l_damageType)
  (JR.throw (JR.newException "AbstractMethodError" "damage")))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this DamageableInterface) l_damageType)
  (JR.throw (JR.newException "AbstractMethodError" "getDamage")))
(JR.inheritStatics "DamageableInterface" "NamedInterface")


(JR.classPackage "DamageableInterface" "org.allbinary.game.combat.damage")

