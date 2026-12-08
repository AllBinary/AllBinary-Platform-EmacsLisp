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

(defclass TouchButtonTurnLeftResource (TouchButtonResource)
  ())

(defvar TouchButtonTurnLeftResource.jcell_instance :jnone)
(defun TouchButtonTurnLeftResource.jstatic_instance ()
  (when (eq TouchButtonTurnLeftResource.jcell_instance :jnone) (setq TouchButtonTurnLeftResource.jcell_instance nil) (setq TouchButtonTurnLeftResource.jcell_instance (TouchButtonTurnLeftResource.jnew_0)))
  TouchButtonTurnLeftResource.jcell_instance)
(defun TouchButtonTurnLeftResource.jset_instance (value) (setq TouchButtonTurnLeftResource.jcell_instance value))
(gv-define-simple-setter TouchButtonTurnLeftResource.jstatic_instance TouchButtonTurnLeftResource.jset_instance)

    
(defun TouchButtonTurnLeftResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonTurnLeftResource.jstatic_instance)))))

    
(defun TouchButtonTurnLeftResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonTurnLeftResource)))
    (TouchButtonTurnLeftResource.jinit_0 this)
    this))

(defun TouchButtonTurnLeftResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_turn_left_arrow_64_by_64.png" "/touch_button_turn_left_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonTurnLeftResource" "TouchButtonResource")


(JR.classPackage "TouchButtonTurnLeftResource" "org.allbinary.input.motion.button")

