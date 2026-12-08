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

(defclass TouchButtonUpResource (TouchButtonResource)
  ())

(defvar TouchButtonUpResource.jcell_instance :jnone)
(defun TouchButtonUpResource.jstatic_instance ()
  (when (eq TouchButtonUpResource.jcell_instance :jnone) (setq TouchButtonUpResource.jcell_instance nil) (setq TouchButtonUpResource.jcell_instance (TouchButtonUpResource.jnew_0)))
  TouchButtonUpResource.jcell_instance)
(defun TouchButtonUpResource.jset_instance (value) (setq TouchButtonUpResource.jcell_instance value))
(gv-define-simple-setter TouchButtonUpResource.jstatic_instance TouchButtonUpResource.jset_instance)

    
(defun TouchButtonUpResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonUpResource.jstatic_instance)))))

    
(defun TouchButtonUpResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonUpResource)))
    (TouchButtonUpResource.jinit_0 this)
    this))

(defun TouchButtonUpResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_up_arrow_64_by_64.png" "/touch_button_up_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonUpResource" "TouchButtonResource")


(JR.classPackage "TouchButtonUpResource" "org.allbinary.input.motion.button")

