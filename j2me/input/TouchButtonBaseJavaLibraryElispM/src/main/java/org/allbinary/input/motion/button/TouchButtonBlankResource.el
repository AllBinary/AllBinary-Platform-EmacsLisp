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

(defclass TouchButtonBlankResource (TouchButtonResource)
  ())

(defvar TouchButtonBlankResource.jcell_instance :jnone)
(defun TouchButtonBlankResource.jstatic_instance ()
  (when (eq TouchButtonBlankResource.jcell_instance :jnone) (setq TouchButtonBlankResource.jcell_instance nil) (setq TouchButtonBlankResource.jcell_instance (TouchButtonBlankResource.jnew_0)))
  TouchButtonBlankResource.jcell_instance)
(defun TouchButtonBlankResource.jset_instance (value) (setq TouchButtonBlankResource.jcell_instance value))
(gv-define-simple-setter TouchButtonBlankResource.jstatic_instance TouchButtonBlankResource.jset_instance)

    
(defun TouchButtonBlankResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonBlankResource.jstatic_instance)))))

    
(defun TouchButtonBlankResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonBlankResource)))
    (TouchButtonBlankResource.jinit_0 this)
    this))

(defun TouchButtonBlankResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_64_by_64.png" "/touch_button_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonBlankResource" "TouchButtonResource")


(JR.classPackage "TouchButtonBlankResource" "org.allbinary.input.motion.button")

