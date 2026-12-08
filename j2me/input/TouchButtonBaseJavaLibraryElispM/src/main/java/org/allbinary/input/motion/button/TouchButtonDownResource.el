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

(defclass TouchButtonDownResource (TouchButtonResource)
  ())

(defvar TouchButtonDownResource.jcell_instance :jnone)
(defun TouchButtonDownResource.jstatic_instance ()
  (when (eq TouchButtonDownResource.jcell_instance :jnone) (setq TouchButtonDownResource.jcell_instance nil) (setq TouchButtonDownResource.jcell_instance (TouchButtonDownResource.jnew_0)))
  TouchButtonDownResource.jcell_instance)
(defun TouchButtonDownResource.jset_instance (value) (setq TouchButtonDownResource.jcell_instance value))
(gv-define-simple-setter TouchButtonDownResource.jstatic_instance TouchButtonDownResource.jset_instance)

    
(defun TouchButtonDownResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonDownResource.jstatic_instance)))))

    
(defun TouchButtonDownResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonDownResource)))
    (TouchButtonDownResource.jinit_0 this)
    this))

(defun TouchButtonDownResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_down_arrow_64_by_64.png" "/touch_button_down_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonDownResource" "TouchButtonResource")


(JR.classPackage "TouchButtonDownResource" "org.allbinary.input.motion.button")

