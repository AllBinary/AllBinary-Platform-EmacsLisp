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

(defclass TouchButtonStrafeRightResource (TouchButtonResource)
  ())

(defvar TouchButtonStrafeRightResource.jcell_instance :jnone)
(defun TouchButtonStrafeRightResource.jstatic_instance ()
  (when (eq TouchButtonStrafeRightResource.jcell_instance :jnone) (setq TouchButtonStrafeRightResource.jcell_instance nil) (setq TouchButtonStrafeRightResource.jcell_instance (TouchButtonStrafeRightResource.jnew_0)))
  TouchButtonStrafeRightResource.jcell_instance)
(defun TouchButtonStrafeRightResource.jset_instance (value) (setq TouchButtonStrafeRightResource.jcell_instance value))
(gv-define-simple-setter TouchButtonStrafeRightResource.jstatic_instance TouchButtonStrafeRightResource.jset_instance)

    
(defun TouchButtonStrafeRightResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonStrafeRightResource.jstatic_instance)))))

    
(defun TouchButtonStrafeRightResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonStrafeRightResource)))
    (TouchButtonStrafeRightResource.jinit_0 this)
    this))

(defun TouchButtonStrafeRightResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_strafe_right_arrow_64_by_64.png" "/touch_button_strafe_right_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonStrafeRightResource" "TouchButtonResource")


(JR.classPackage "TouchButtonStrafeRightResource" "org.allbinary.input.motion.button")

