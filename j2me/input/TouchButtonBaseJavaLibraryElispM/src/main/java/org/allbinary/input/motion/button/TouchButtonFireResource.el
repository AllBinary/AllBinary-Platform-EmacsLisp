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

(defclass TouchButtonFireResource (TouchButtonResource)
  ())

(defvar TouchButtonFireResource.jcell_instance :jnone)
(defun TouchButtonFireResource.jstatic_instance ()
  (when (eq TouchButtonFireResource.jcell_instance :jnone) (setq TouchButtonFireResource.jcell_instance nil) (setq TouchButtonFireResource.jcell_instance (TouchButtonFireResource.jnew_0)))
  TouchButtonFireResource.jcell_instance)
(defun TouchButtonFireResource.jset_instance (value) (setq TouchButtonFireResource.jcell_instance value))
(gv-define-simple-setter TouchButtonFireResource.jstatic_instance TouchButtonFireResource.jset_instance)

    
(defun TouchButtonFireResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonFireResource.jstatic_instance)))))

    
(defun TouchButtonFireResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonFireResource)))
    (TouchButtonFireResource.jinit_0 this)
    this))

(defun TouchButtonFireResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_fire_64_by_64.png" "/touch_button_fire_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonFireResource" "TouchButtonResource")


(JR.classPackage "TouchButtonFireResource" "org.allbinary.input.motion.button")

