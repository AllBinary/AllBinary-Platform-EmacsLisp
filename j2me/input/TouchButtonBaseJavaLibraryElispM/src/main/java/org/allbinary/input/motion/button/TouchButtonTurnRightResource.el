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

(defclass TouchButtonTurnRightResource (TouchButtonResource)
  ())

(defvar TouchButtonTurnRightResource.jcell_instance :jnone)
(defun TouchButtonTurnRightResource.jstatic_instance ()
  (when (eq TouchButtonTurnRightResource.jcell_instance :jnone) (setq TouchButtonTurnRightResource.jcell_instance nil) (setq TouchButtonTurnRightResource.jcell_instance (TouchButtonTurnRightResource.jnew_0)))
  TouchButtonTurnRightResource.jcell_instance)
(defun TouchButtonTurnRightResource.jset_instance (value) (setq TouchButtonTurnRightResource.jcell_instance value))
(gv-define-simple-setter TouchButtonTurnRightResource.jstatic_instance TouchButtonTurnRightResource.jset_instance)

    
(defun TouchButtonTurnRightResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonTurnRightResource.jstatic_instance)))))

    
(defun TouchButtonTurnRightResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonTurnRightResource)))
    (TouchButtonTurnRightResource.jinit_0 this)
    this))

(defun TouchButtonTurnRightResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_turn_right_arrow_64_by_64.png" "/touch_button_turn_right_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonTurnRightResource" "TouchButtonResource")


(JR.classPackage "TouchButtonTurnRightResource" "org.allbinary.input.motion.button")

