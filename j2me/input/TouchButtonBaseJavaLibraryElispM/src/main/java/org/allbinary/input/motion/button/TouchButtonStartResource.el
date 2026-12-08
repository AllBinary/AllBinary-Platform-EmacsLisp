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

(defclass TouchButtonStartResource (TouchButtonResource)
  ())

(defvar TouchButtonStartResource.jcell_instance :jnone)
(defun TouchButtonStartResource.jstatic_instance ()
  (when (eq TouchButtonStartResource.jcell_instance :jnone) (setq TouchButtonStartResource.jcell_instance nil) (setq TouchButtonStartResource.jcell_instance (TouchButtonStartResource.jnew_0)))
  TouchButtonStartResource.jcell_instance)
(defun TouchButtonStartResource.jset_instance (value) (setq TouchButtonStartResource.jcell_instance value))
(gv-define-simple-setter TouchButtonStartResource.jstatic_instance TouchButtonStartResource.jset_instance)

    
(defun TouchButtonStartResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonStartResource.jstatic_instance)))))

    
(defun TouchButtonStartResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonStartResource)))
    (TouchButtonStartResource.jinit_0 this)
    this))

(defun TouchButtonStartResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_start_64_by_64.png" "/touch_button_start_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonStartResource" "TouchButtonResource")


(JR.classPackage "TouchButtonStartResource" "org.allbinary.input.motion.button")

