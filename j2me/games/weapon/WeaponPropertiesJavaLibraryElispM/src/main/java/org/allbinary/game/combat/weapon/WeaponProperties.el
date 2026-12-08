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
;;;; package org.allbinary.game.combat.weapon

(defclass WeaponProperties (SimpleWeaponProperties)
  ((f_reloadTime :initform 0)
   (f_targetingTime :initform 0)
   (f_speed :initform nil)
   (f_MAX :initform 0)
   (f_ZERO :initform 0)))

(defvar WeaponProperties.jcell_NULL_WEAPON_PROPERTIES :jnone)
(defun WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES ()
  (when (eq WeaponProperties.jcell_NULL_WEAPON_PROPERTIES :jnone) (setq WeaponProperties.jcell_NULL_WEAPON_PROPERTIES nil) (setq WeaponProperties.jcell_NULL_WEAPON_PROPERTIES (WeaponProperties.jnew_5 0 0 0 0 (JR.i16 0))))
  WeaponProperties.jcell_NULL_WEAPON_PROPERTIES)
(defun WeaponProperties.jset_NULL_WEAPON_PROPERTIES (value) (setq WeaponProperties.jcell_NULL_WEAPON_PROPERTIES value))
(gv-define-simple-setter WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES WeaponProperties.jset_NULL_WEAPON_PROPERTIES)

(defvar WeaponProperties.jcell_messageSent :jnone)
(defun WeaponProperties.jstatic_messageSent ()
  (when (eq WeaponProperties.jcell_messageSent :jnone) (setq WeaponProperties.jcell_messageSent nil) (setq WeaponProperties.jcell_messageSent nil))
  WeaponProperties.jcell_messageSent)
(defun WeaponProperties.jset_messageSent (value) (setq WeaponProperties.jcell_messageSent value))
(gv-define-simple-setter WeaponProperties.jstatic_messageSent WeaponProperties.jset_messageSent)

(defvar WeaponProperties.jcell_DAMAGE :jnone)
(defun WeaponProperties.jstatic_DAMAGE ()
  (when (eq WeaponProperties.jcell_DAMAGE :jnone) (setq WeaponProperties.jcell_DAMAGE nil) (setq WeaponProperties.jcell_DAMAGE "Damage: "))
  WeaponProperties.jcell_DAMAGE)
(defun WeaponProperties.jset_DAMAGE (value) (setq WeaponProperties.jcell_DAMAGE value))
(gv-define-simple-setter WeaponProperties.jstatic_DAMAGE WeaponProperties.jset_DAMAGE)

(defvar WeaponProperties.jcell_RANGE :jnone)
(defun WeaponProperties.jstatic_RANGE ()
  (when (eq WeaponProperties.jcell_RANGE :jnone) (setq WeaponProperties.jcell_RANGE nil) (setq WeaponProperties.jcell_RANGE "Range: "))
  WeaponProperties.jcell_RANGE)
(defun WeaponProperties.jset_RANGE (value) (setq WeaponProperties.jcell_RANGE value))
(gv-define-simple-setter WeaponProperties.jstatic_RANGE WeaponProperties.jset_RANGE)

(defvar WeaponProperties.jcell_RELOAD :jnone)
(defun WeaponProperties.jstatic_RELOAD ()
  (when (eq WeaponProperties.jcell_RELOAD :jnone) (setq WeaponProperties.jcell_RELOAD nil) (setq WeaponProperties.jcell_RELOAD "Reload: "))
  WeaponProperties.jcell_RELOAD)
(defun WeaponProperties.jset_RELOAD (value) (setq WeaponProperties.jcell_RELOAD value))
(gv-define-simple-setter WeaponProperties.jstatic_RELOAD WeaponProperties.jset_RELOAD)

    
(defun WeaponProperties.jnew_5 (l_reloadTime l_targetingTime l_speed l_damage l_dissipation)
  (let ((this (make-instance 'WeaponProperties)))
    (WeaponProperties.jinit_5 this l_reloadTime l_targetingTime l_speed l_damage l_dissipation)
    this))

(defun WeaponProperties.jinit_5 (this l_reloadTime l_targetingTime l_speed l_damage l_dissipation)
  (JR.superInit "SimpleWeaponProperties" 0 this)
    
    
    (setf (slot-value this 'f_speed) (BasicDecimal.jstatic_ZERO_BIGDECIMAL))
    (setf (slot-value this 'f_MAX) 10240)
    (setf (slot-value this 'f_ZERO) 0)
  (let (l_MESSAGE l_commonStrings l_unscaledDamage l_scaledDissipation l_value)
    (cl-block jreturn
        (if (and (and (< l_speed (JR.lexicalField this 'f_MAX)) (/= l_speed 0)) (not (WeaponProperties.jstatic_messageSent)))
            (progn
            (setf l_MESSAGE "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ")
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendlong_1 (jm_append_1 (StringMaker.jnew_0) l_MESSAGE) l_speed)) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
            (setf (WeaponProperties.jstatic_messageSent) t)))
        (jm_setReloadTime_1 this l_reloadTime)
        (jm_setTargetingTime_1 this l_targetingTime)
        (jm_setDamage_1 this l_damage)
        (jm_setDissipation_1 this l_dissipation)
        (jm_setSpeed_1 this (BasicDecimal.jnew_1 l_speed))
        (if (/= l_dissipation (JR.lexicalField this 'f_ZERO))
            (progn
            (setf l_unscaledDamage (JR.i64 (* (jm_getUnscaled_0 (JR.lexicalField this 'f_speed)) (JR.i64 l_damage))))
            (setf l_scaledDissipation (JR.i32 (* (JR.i32 l_dissipation) (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_speed)))))
            (setf l_value (JR.ldiv l_unscaledDamage (JR.i64 l_scaledDissipation)))
            (jm_setRange_1 this (JR.idiv (JR.i32 (JR.i64 (* l_value 9))) 10))))))
  this)

    
(unless (fboundp 'jm_setReloadTime_1) (cl-defgeneric jm_setReloadTime_1 (this p1)))
(cl-defmethod jm_setReloadTime_1 ((this WeaponProperties) l_reloadTime)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_reloadTime) l_reloadTime))))

    
(unless (fboundp 'jm_getReloadTime_0) (cl-defgeneric jm_getReloadTime_0 (this)))
(cl-defmethod jm_getReloadTime_0 ((this WeaponProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_reloadTime)))))

    
(unless (fboundp 'jm_setTargetingTime_1) (cl-defgeneric jm_setTargetingTime_1 (this p1)))
(cl-defmethod jm_setTargetingTime_1 ((this WeaponProperties) l_targetingTime)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_targetingTime) l_targetingTime))))

    
(unless (fboundp 'jm_getTargetingTime_0) (cl-defgeneric jm_getTargetingTime_0 (this)))
(cl-defmethod jm_getTargetingTime_0 ((this WeaponProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_targetingTime)))))

    
(unless (fboundp 'jm_getSpeed_0) (cl-defgeneric jm_getSpeed_0 (this)))
(cl-defmethod jm_getSpeed_0 ((this WeaponProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_speed)))))

    
(unless (fboundp 'jm_setSpeed_1) (cl-defgeneric jm_setSpeed_1 (this p1)))
(cl-defmethod jm_setSpeed_1 ((this WeaponProperties) l_speed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_speed) l_speed))))

    
(unless (fboundp 'jm_getDamageI_1) (cl-defgeneric jm_getDamageI_1 (this p1)))
(cl-defmethod jm_getDamageI_1 ((this WeaponProperties) l_range)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (jm_getDamage_0 this) (JR.idiv (JR.i32 (* (JR.i32 (jm_getDissipation_0 this)) l_range)) (jm_getScaled_0 (JR.lexicalField this 'f_speed)))))))))

    
(unless (fboundp 'jm_toStringArray_0) (cl-defgeneric jm_toStringArray_0 (this)))
(cl-defmethod jm_toStringArray_0 ((this WeaponProperties))
  (let (l_index l_stringArray l_stringBuffer)
    (cl-block jreturn
        (setf l_index 0)
        (setf l_stringArray (JR.newArray nil 3))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf (aref l_stringArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (jm_toString_0 (jm_appendint_1 (jm_append_1 l_stringBuffer (WeaponProperties.jstatic_DAMAGE)) (jm_getDamage_0 this))))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (setf (aref l_stringArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (jm_toString_0 (jm_appendint_1 (jm_append_1 l_stringBuffer (WeaponProperties.jstatic_RANGE)) (jm_getRange_0 this))))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (setf (aref l_stringArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (jm_toString_0 (jm_appendlong_1 (jm_append_1 l_stringBuffer (WeaponProperties.jstatic_RELOAD)) (jm_getReloadTime_0 this))))
        (cl-return-from jreturn l_stringArray))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this WeaponProperties))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_appendint_1 (jm_append_1 l_stringBuffer (WeaponProperties.jstatic_DAMAGE)) (jm_getDamage_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_appendint_1 (jm_append_1 l_stringBuffer (WeaponProperties.jstatic_RANGE)) (jm_getRange_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_appendlong_1 (jm_append_1 l_stringBuffer (WeaponProperties.jstatic_RELOAD)) (jm_getReloadTime_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "WeaponProperties" "SimpleWeaponProperties")


(JR.classPackage "WeaponProperties" "org.allbinary.game.combat.weapon")

