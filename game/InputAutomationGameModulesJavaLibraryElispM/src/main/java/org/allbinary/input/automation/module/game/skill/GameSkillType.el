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
;;;; package org.allbinary.input.automation.module.game.skill

(defclass GameSkillType (JObject)
  ((f_SPELL_GAME_SKILL_TYPE :initform nil)
   (f_name :initform nil)))

(defvar GameSkillType.jcell_MANA :jnone)
(defun GameSkillType.jstatic_MANA ()
  (when (eq GameSkillType.jcell_MANA :jnone) (setq GameSkillType.jcell_MANA nil) (setq GameSkillType.jcell_MANA (GameSkillType.jnew_1 "Mana")))
  GameSkillType.jcell_MANA)
(defun GameSkillType.jset_MANA (value) (setq GameSkillType.jcell_MANA value))
(gv-define-simple-setter GameSkillType.jstatic_MANA GameSkillType.jset_MANA)

(defvar GameSkillType.jcell_REPLENISH :jnone)
(defun GameSkillType.jstatic_REPLENISH ()
  (when (eq GameSkillType.jcell_REPLENISH :jnone) (setq GameSkillType.jcell_REPLENISH nil) (setq GameSkillType.jcell_REPLENISH (GameSkillType.jnew_1 "Replenish")))
  GameSkillType.jcell_REPLENISH)
(defun GameSkillType.jset_REPLENISH (value) (setq GameSkillType.jcell_REPLENISH value))
(gv-define-simple-setter GameSkillType.jstatic_REPLENISH GameSkillType.jset_REPLENISH)

(defvar GameSkillType.jcell_TIMED :jnone)
(defun GameSkillType.jstatic_TIMED ()
  (when (eq GameSkillType.jcell_TIMED :jnone) (setq GameSkillType.jcell_TIMED nil) (setq GameSkillType.jcell_TIMED (GameSkillType.jnew_1 "Timed")))
  GameSkillType.jcell_TIMED)
(defun GameSkillType.jset_TIMED (value) (setq GameSkillType.jcell_TIMED value))
(gv-define-simple-setter GameSkillType.jstatic_TIMED GameSkillType.jset_TIMED)

(defvar GameSkillType.jcell_ATTACK :jnone)
(defun GameSkillType.jstatic_ATTACK ()
  (when (eq GameSkillType.jcell_ATTACK :jnone) (setq GameSkillType.jcell_ATTACK nil) (setq GameSkillType.jcell_ATTACK (GameSkillType.jnew_1 "Attack")))
  GameSkillType.jcell_ATTACK)
(defun GameSkillType.jset_ATTACK (value) (setq GameSkillType.jcell_ATTACK value))
(gv-define-simple-setter GameSkillType.jstatic_ATTACK GameSkillType.jset_ATTACK)

(defvar GameSkillType.jcell_TRANSPORT :jnone)
(defun GameSkillType.jstatic_TRANSPORT ()
  (when (eq GameSkillType.jcell_TRANSPORT :jnone) (setq GameSkillType.jcell_TRANSPORT nil) (setq GameSkillType.jcell_TRANSPORT (GameSkillType.jnew_1 "Transport")))
  GameSkillType.jcell_TRANSPORT)
(defun GameSkillType.jset_TRANSPORT (value) (setq GameSkillType.jcell_TRANSPORT value))
(gv-define-simple-setter GameSkillType.jstatic_TRANSPORT GameSkillType.jset_TRANSPORT)

    
(defun GameSkillType.jnew_1 (l_name)
  (let ((this (make-instance 'GameSkillType)))
    (GameSkillType.jinit_1 this l_name)
    this))

(defun GameSkillType.jinit_1 (this l_name)
    (setf (slot-value this 'f_SPELL_GAME_SKILL_TYPE) "SpellGameSkillType: ")
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GameSkillType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GameSkillType) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameSkillType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.lexicalField this 'f_SPELL_GAME_SKILL_TYPE) (jm_getName_0 this))))))


(JR.classPackage "GameSkillType" "org.allbinary.input.automation.module.game.skill")

