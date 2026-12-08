;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.rts.technology

(defclass DamageTechnology (JObject)
  ((f_level :initform 0)
   (f_maxLevel :initform 0)))

(JR.registerInterfaces (quote DamageTechnology) (quote (RTSInterface )))

    
(defun DamageTechnology.jnew_1 (l_maxLevel)
  (let ((this (make-instance 'DamageTechnology)))
    (DamageTechnology.jinit_1 this l_maxLevel)
    this))

(defun DamageTechnology.jinit_1 (this l_maxLevel)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxLevel) l_maxLevel)))
  this)

    
(unless (fboundp 'jm_isCompleted_0) (cl-defgeneric jm_isCompleted_0 (this)))
(cl-defmethod jm_isCompleted_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getPercentComplete_0) (cl-defgeneric jm_getPercentComplete_0 (this)))
(cl-defmethod jm_getPercentComplete_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_level)))))

    
(unless (fboundp 'jm_getMaxLevel_0) (cl-defgeneric jm_getMaxLevel_0 (this)))
(cl-defmethod jm_getMaxLevel_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxLevel)))))

    
(unless (fboundp 'jm_getCost_0) (cl-defgeneric jm_getCost_0 (this)))
(cl-defmethod jm_getCost_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_downgrade_0) (cl-defgeneric jm_downgrade_0 (this)))
(cl-defmethod jm_downgrade_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDowngradeCost_0) (cl-defgeneric jm_getDowngradeCost_0 (this)))
(cl-defmethod jm_getDowngradeCost_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_isDowngradeable_0) (cl-defgeneric jm_isDowngradeable_0 (this)))
(cl-defmethod jm_isDowngradeable_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (cl-defgeneric jm_getUpgradeCost_0 (this)))
(cl-defmethod jm_getUpgradeCost_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (JR.i32 (* (jm_getLevel_0 this) (jm_getLevel_0 this))) 1000))))))

    
(unless (fboundp 'jm_isUpgradeable_0) (cl-defgeneric jm_isUpgradeable_0 (this)))
(cl-defmethod jm_isUpgradeable_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (if (< (jm_getLevel_0 this) (jm_getMaxLevel_0 this))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_upgrade_0) (cl-defgeneric jm_upgrade_0 (this)))
(cl-defmethod jm_upgrade_0 ((this DamageTechnology))
  (let (l_unitTechnologySingletonFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) (JR.i32 (+ (JR.lexicalField this 'f_level) 1)))
        (setf l_unitTechnologySingletonFactory (UnitTechnologySingletonFactory.jm_getInstance_0))
        (jm_setDamage_1 l_unitTechnologySingletonFactory (JR.i32 (+ (jm_getDamage_0 l_unitTechnologySingletonFactory) (JR.i32 (* (jm_getLevel_0 this) 100))))))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (cl-defgeneric jm_isSelfUpgradeable_0 (this)))
(cl-defmethod jm_isSelfUpgradeable_0 ((this DamageTechnology))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "DamageTechnology" "RTSInterface")


(JR.classPackage "DamageTechnology" "org.allbinary.game.rts.technology")

