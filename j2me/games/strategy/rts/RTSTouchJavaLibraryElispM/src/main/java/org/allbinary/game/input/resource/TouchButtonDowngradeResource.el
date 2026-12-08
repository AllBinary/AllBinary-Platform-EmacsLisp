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

(defclass TouchButtonDowngradeResource (TouchButtonResource)
  ())

(defvar TouchButtonDowngradeResource.jcell_instance :jnone)
(defun TouchButtonDowngradeResource.jstatic_instance ()
  (when (eq TouchButtonDowngradeResource.jcell_instance :jnone) (setq TouchButtonDowngradeResource.jcell_instance nil) (setq TouchButtonDowngradeResource.jcell_instance (TouchButtonDowngradeResource.jnew_0)))
  TouchButtonDowngradeResource.jcell_instance)
(defun TouchButtonDowngradeResource.jset_instance (value) (setq TouchButtonDowngradeResource.jcell_instance value))
(gv-define-simple-setter TouchButtonDowngradeResource.jstatic_instance TouchButtonDowngradeResource.jset_instance)

    
(defun TouchButtonDowngradeResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonDowngradeResource.jstatic_instance)))))

    
(defun TouchButtonDowngradeResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonDowngradeResource)))
    (TouchButtonDowngradeResource.jinit_0 this)
    this))

(defun TouchButtonDowngradeResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_downgrade_64_by_64.png" "/touch_button_downgrade_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonDowngradeResource" "TouchButtonResource")


(JR.classPackage "TouchButtonDowngradeResource" "org.allbinary.game.input.resource")

