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

(defclass Health (JObject)
  ((f_health :initform 0)
   (f_maxHealth :initform 0)
   (f_healthListenerInterface :initform nil)))

(JR.registerInterfaces (quote Health) (quote (HealthInterface )))

(defvar Health.jcell_NULL_HEALTH :jnone)
(defun Health.jstatic_NULL_HEALTH ()
  (when (eq Health.jcell_NULL_HEALTH :jnone) (setq Health.jcell_NULL_HEALTH nil) (setq Health.jcell_NULL_HEALTH (Health.jnew_1 0)))
  Health.jcell_NULL_HEALTH)
(defun Health.jset_NULL_HEALTH (value) (setq Health.jcell_NULL_HEALTH value))
(gv-define-simple-setter Health.jstatic_NULL_HEALTH Health.jset_NULL_HEALTH)

(defvar Health.jcell_NAME :jnone)
(defun Health.jstatic_NAME ()
  (when (eq Health.jcell_NAME :jnone) (setq Health.jcell_NAME nil) (setq Health.jcell_NAME "Health Resource"))
  Health.jcell_NAME)
(defun Health.jset_NAME (value) (setq Health.jcell_NAME value))
(gv-define-simple-setter Health.jstatic_NAME Health.jset_NAME)

(defvar Health.jcell_HEALTH_LABEL :jnone)
(defun Health.jstatic_HEALTH_LABEL ()
  (when (eq Health.jcell_HEALTH_LABEL :jnone) (setq Health.jcell_HEALTH_LABEL nil) (setq Health.jcell_HEALTH_LABEL "Health: "))
  Health.jcell_HEALTH_LABEL)
(defun Health.jset_HEALTH_LABEL (value) (setq Health.jcell_HEALTH_LABEL value))
(gv-define-simple-setter Health.jstatic_HEALTH_LABEL Health.jset_HEALTH_LABEL)

(defvar Health.jcell_MAX_HEALTH_LABEL :jnone)
(defun Health.jstatic_MAX_HEALTH_LABEL ()
  (when (eq Health.jcell_MAX_HEALTH_LABEL :jnone) (setq Health.jcell_MAX_HEALTH_LABEL nil) (setq Health.jcell_MAX_HEALTH_LABEL " Max: "))
  Health.jcell_MAX_HEALTH_LABEL)
(defun Health.jset_MAX_HEALTH_LABEL (value) (setq Health.jcell_MAX_HEALTH_LABEL value))
(gv-define-simple-setter Health.jstatic_MAX_HEALTH_LABEL Health.jset_MAX_HEALTH_LABEL)

    
(defun Health.jnew_1 (l_maxHealth)
  (let ((this (make-instance 'Health)))
    (Health.jinit_1 this l_maxHealth)
    this))

(defun Health.jinit_1 (this l_maxHealth)
    
    
    (setf (slot-value this 'f_healthListenerInterface) (NullHealthListener.jstatic_NULL_HEALTH_LISTENER))
  (let ()
    (cl-block jreturn
        (jm_setMaxHealth_1 this l_maxHealth)
        (jm_setHealth_1 this l_maxHealth)))
  this)

    
(unless (fboundp 'jm_heal_1) (cl-defgeneric jm_heal_1 (this p1)))
(cl-defmethod jm_heal_1 ((this Health) l_ahealth)
  (let (l_newHealth)
    (cl-block jreturn
        (setf l_newHealth (JR.i32 (+ (jm_getHealth_0 this) l_ahealth)))
        (if (> l_newHealth (jm_getMaxHealth_0 this))
            (progn
            (jm_setHealth_1 this (jm_getMaxHealth_0 this)))
            (progn
            (jm_setHealth_1 this l_newHealth))))))

    
(unless (fboundp 'jm_healMax_0) (cl-defgeneric jm_healMax_0 (this)))
(cl-defmethod jm_healMax_0 ((this Health))
  (let ()
    (cl-block jreturn
        (jm_setHealth_1 this (jm_getMaxHealth_0 this)))))

    
(unless (fboundp 'jm_isDamaged_0) (cl-defgeneric jm_isDamaged_0 (this)))
(cl-defmethod jm_isDamaged_0 ((this Health))
  (let ()
    (cl-block jreturn
        (if (/= (jm_getHealth_0 this) (jm_getMaxHealth_0 this))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_damage_1) (cl-defgeneric jm_damage_1 (this p1)))
(cl-defmethod jm_damage_1 ((this Health) l_ahealth)
  (let (l_stringBuffer l_health)
    (cl-block jreturn
        (if (< l_ahealth 0)
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "******* Trying to heal when damaging. Damage: ")
            (jm_appendint_1 l_stringBuffer l_ahealth)
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_append_1 l_stringBuffer (jm_toString_0 this))
            (ForcedLogUtil.jm_log_2 (jm_toString_0 l_stringBuffer) this)
            (cl-return-from jreturn)))
        (setf l_health (JR.i32 (- (jm_getHealth_0 this) l_ahealth)))
        (jm_setHealth_1 this l_health))))

    
(unless (fboundp 'jm_isAlive_0) (cl-defgeneric jm_isAlive_0 (this)))
(cl-defmethod jm_isAlive_0 ((this Health))
  (let ()
    (cl-block jreturn
        (if (<= (jm_getHealth_0 this) 0)
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_getMaxHealth_0) (cl-defgeneric jm_getMaxHealth_0 (this)))
(cl-defmethod jm_getMaxHealth_0 ((this Health))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxHealth)))))

    
(unless (fboundp 'jm_setMaxHealth_1) (cl-defgeneric jm_setMaxHealth_1 (this p1)))
(cl-defmethod jm_setMaxHealth_1 ((this Health) l_maxHealth)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxHealth) l_maxHealth))))

    
(unless (fboundp 'jm_setHealth_1) (cl-defgeneric jm_setHealth_1 (this p1)))
(cl-defmethod jm_setHealth_1 ((this Health) l_health)
  (let ()
    (cl-block jreturn
        (if (> l_health (jm_getMaxHealth_0 this))
            (progn
            (setf (JR.lexicalField this 'f_health) (jm_getMaxHealth_0 this)))
            (if (< l_health 0)
            (progn
            (setf (JR.lexicalField this 'f_health) 0))
            (progn
            (setf (JR.lexicalField this 'f_health) l_health))))
        (if (not (null (JR.lexicalField this 'f_healthListenerInterface)))
            (progn
            (jm_onHealthChange_0 (JR.lexicalField this 'f_healthListenerInterface)))))))

    
(unless (fboundp 'jm_getHealth_0) (cl-defgeneric jm_getHealth_0 (this)))
(cl-defmethod jm_getHealth_0 ((this Health))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_health)))))

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this Health) l_healthGraphic)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_healthListenerInterface) l_healthGraphic))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Health))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (Health.jstatic_HEALTH_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_health))
        (jm_append_1 l_stringBuffer (Health.jstatic_MAX_HEALTH_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_maxHealth))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "Health" "HealthInterface")


(JR.classPackage "Health" "org.allbinary.game.health")

