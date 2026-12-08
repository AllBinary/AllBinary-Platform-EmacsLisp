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

(defclass TouchButtonReverseResource (TouchButtonResource)
  ())

(defvar TouchButtonReverseResource.jcell_instance :jnone)
(defun TouchButtonReverseResource.jstatic_instance ()
  (when (eq TouchButtonReverseResource.jcell_instance :jnone) (setq TouchButtonReverseResource.jcell_instance nil) (setq TouchButtonReverseResource.jcell_instance (TouchButtonReverseResource.jnew_0)))
  TouchButtonReverseResource.jcell_instance)
(defun TouchButtonReverseResource.jset_instance (value) (setq TouchButtonReverseResource.jcell_instance value))
(gv-define-simple-setter TouchButtonReverseResource.jstatic_instance TouchButtonReverseResource.jset_instance)

    
(defun TouchButtonReverseResource.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonReverseResource.jstatic_instance)))))

    
(defun TouchButtonReverseResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonReverseResource)))
    (TouchButtonReverseResource.jinit_0 this)
    this))

(defun TouchButtonReverseResource.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_reverse_64_by_64.png" "/touch_button_reverse_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonReverseResource" "TouchButtonResource")


(JR.classPackage "TouchButtonReverseResource" "org.allbinary.input.motion.button")

