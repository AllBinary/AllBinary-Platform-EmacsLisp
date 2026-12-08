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
;;;; package org.allbinary.game.health

(defclass HealthInterface (JObject)
  ())

(defun HealthInterface.jnew_0 ()
  (let ((this (make-instance 'HealthInterface)))
    (HealthInterface.jinit_0 this)
    this))

(defun HealthInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isAlive_0) (cl-defgeneric jm_isAlive_0 (this)))
(cl-defmethod jm_isAlive_0 ((this HealthInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isAlive")))

    
(unless (fboundp 'jm_damage_1) (cl-defgeneric jm_damage_1 (this p1)))
(cl-defmethod jm_damage_1 ((this HealthInterface) l_ahealth)
  (JR.throw (JR.newException "AbstractMethodError" "damage")))

    
(unless (fboundp 'jm_heal_1) (cl-defgeneric jm_heal_1 (this p1)))
(cl-defmethod jm_heal_1 ((this HealthInterface) l_ahealth)
  (JR.throw (JR.newException "AbstractMethodError" "heal")))

    
(unless (fboundp 'jm_healMax_0) (cl-defgeneric jm_healMax_0 (this)))
(cl-defmethod jm_healMax_0 ((this HealthInterface))
  (JR.throw (JR.newException "AbstractMethodError" "healMax")))

    
(unless (fboundp 'jm_getMaxHealth_0) (cl-defgeneric jm_getMaxHealth_0 (this)))
(cl-defmethod jm_getMaxHealth_0 ((this HealthInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxHealth")))

    
(unless (fboundp 'jm_setMaxHealth_1) (cl-defgeneric jm_setMaxHealth_1 (this p1)))
(cl-defmethod jm_setMaxHealth_1 ((this HealthInterface) l_maxHealth)
  (JR.throw (JR.newException "AbstractMethodError" "setMaxHealth")))

    
(unless (fboundp 'jm_getHealth_0) (cl-defgeneric jm_getHealth_0 (this)))
(cl-defmethod jm_getHealth_0 ((this HealthInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHealth")))

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this HealthInterface) l_healthListenerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addListener")))


(JR.classPackage "HealthInterface" "org.allbinary.game.health")

