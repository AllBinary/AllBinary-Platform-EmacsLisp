;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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
;;;; package org.allbinary.game.input.resource

(defclass TouchButtonUpgradeResource (TouchButtonResource)
  ())

(defvar TouchButtonUpgradeResource.jcell_instance :jnone)
(defun TouchButtonUpgradeResource.jstatic_instance ()
  (when (eq TouchButtonUpgradeResource.jcell_instance :jnone) (setq TouchButtonUpgradeResource.jcell_instance nil) (setq TouchButtonUpgradeResource.jcell_instance (TouchButtonUpgradeResource.jnew_0)))
  TouchButtonUpgradeResource.jcell_instance)
(defun TouchButtonUpgradeResource.jset_instance (value) (setq TouchButtonUpgradeResource.jcell_instance value))
(gv-define-simple-setter TouchButtonUpgradeResource.jstatic_instance TouchButtonUpgradeResource.jset_instance)

    
(defun TouchButtonUpgradeResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonUpgradeResource.jstatic_instance)))))

    
(defun TouchButtonUpgradeResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonUpgradeResource)))
    (TouchButtonUpgradeResource.jinit_0 this)
    this))

(defun TouchButtonUpgradeResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_upgrade_64_by_64.png" "/touch_button_upgrade_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonUpgradeResource" "TouchButtonResource")


(JR.classPackage "TouchButtonUpgradeResource" "org.allbinary.game.input.resource")

