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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonStrafeLeftResource (TouchButtonResource)
  ())

(defvar TouchButtonStrafeLeftResource.jcell_instance :jnone)
(defun TouchButtonStrafeLeftResource.jstatic_instance ()
  (when (eq TouchButtonStrafeLeftResource.jcell_instance :jnone) (setq TouchButtonStrafeLeftResource.jcell_instance nil) (setq TouchButtonStrafeLeftResource.jcell_instance (TouchButtonStrafeLeftResource.jnew_0)))
  TouchButtonStrafeLeftResource.jcell_instance)
(defun TouchButtonStrafeLeftResource.jset_instance (value) (setq TouchButtonStrafeLeftResource.jcell_instance value))
(gv-define-simple-setter TouchButtonStrafeLeftResource.jstatic_instance TouchButtonStrafeLeftResource.jset_instance)

    
(defun TouchButtonStrafeLeftResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonStrafeLeftResource.jstatic_instance)))))

    
(defun TouchButtonStrafeLeftResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonStrafeLeftResource)))
    (TouchButtonStrafeLeftResource.jinit_0 this)
    this))

(defun TouchButtonStrafeLeftResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_strafe_left_arrow_64_by_64.png" "/touch_button_strafe_left_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonStrafeLeftResource" "TouchButtonResource")


(JR.classPackage "TouchButtonStrafeLeftResource" "org.allbinary.input.motion.button")

