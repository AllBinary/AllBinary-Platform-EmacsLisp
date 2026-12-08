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
;;;; package org.allbinary.game.ag.layer.weapon.mine

(defclass MineWeaponResources (BasicGameResources)
  ((f_DROP_TEXT_RESOURCE :initform nil)
   (f_DROP_RESOURCE :initform nil)
   (f_DROP_ICON_RESOURCE :initform nil)))

(defvar MineWeaponResources.jcell_instance :jnone)
(defun MineWeaponResources.jstatic_instance ()
  (when (eq MineWeaponResources.jcell_instance :jnone) (setq MineWeaponResources.jcell_instance nil) (setq MineWeaponResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  MineWeaponResources.jcell_instance)
(defun MineWeaponResources.jset_instance (value) (setq MineWeaponResources.jcell_instance value))
(gv-define-simple-setter MineWeaponResources.jstatic_instance MineWeaponResources.jset_instance)

    
(defun MineWeaponResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (MineWeaponResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (MineWeaponResources.jstatic_instance) (MineWeaponResources.jnew_0))))
        (cl-return-from jreturn (MineWeaponResources.jstatic_instance)))))

    
(defun MineWeaponResources.jnew_0 ()
  (let ((this (make-instance 'MineWeaponResources)))
    (MineWeaponResources.jinit_0 this)
    this))

(defun MineWeaponResources.jinit_0 (this)
  (JR.superInit "BasicGameResources" 0 this)
    (setf (slot-value this 'f_DROP_TEXT_RESOURCE) "/mine_drop_text_20_by_20.png")
    (setf (slot-value this 'f_DROP_RESOURCE) "/mine_drop_20_by_20.png")
    (setf (slot-value this 'f_DROP_ICON_RESOURCE) "/mine_drop_icon_20_by_20.png")
  (let (l_ROOT l_SMALL l_MEDIUM l_SIZE_FOUR l_SIZE_FIVE l_SIZE_SIX l_SIZE)
    (cl-block jreturn
        (setf l_ROOT "/mine")
        (setf l_SMALL "_20_by_20.png")
        (setf l_MEDIUM l_SMALL)
        (setf l_SIZE_FOUR l_SMALL)
        (setf l_SIZE_FIVE l_SMALL)
        (setf l_SIZE_SIX l_SMALL)
        (setf l_SIZE (vector l_SMALL l_MEDIUM l_SIZE_FOUR l_SIZE_FIVE l_SIZE_SIX))
        (JR.superCall (quote BasicGameResources) (function jm_init_2) this l_ROOT l_SIZE)))
  this)
(JR.inheritStatics "MineWeaponResources" "BasicGameResources")


(JR.classPackage "MineWeaponResources" "org.allbinary.game.ag.layer.weapon.mine")

