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

(defclass DamageFloaters (Paintable)
  ())

(defvar DamageFloaters.jcell_SINGLETON :jnone)
(defun DamageFloaters.jstatic_SINGLETON ()
  (when (eq DamageFloaters.jcell_SINGLETON :jnone) (setq DamageFloaters.jcell_SINGLETON nil) (setq DamageFloaters.jcell_SINGLETON (DamageFloaters.jnew_0)))
  DamageFloaters.jcell_SINGLETON)
(defun DamageFloaters.jset_SINGLETON (value) (setq DamageFloaters.jcell_SINGLETON value))
(gv-define-simple-setter DamageFloaters.jstatic_SINGLETON DamageFloaters.jset_SINGLETON)

(defun DamageFloaters.jnew_0 ()
  (let ((this (make-instance 'DamageFloaters)))
    (DamageFloaters.jinit_0 this)
    this))

(defun DamageFloaters.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
  this)

    
(defun DamageFloaters.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DamageFloaters.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this DamageFloaters) l_damage)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "DamageFloaters" "Paintable")


(JR.classPackage "DamageFloaters" "org.allbinary.game.combat.damage")

