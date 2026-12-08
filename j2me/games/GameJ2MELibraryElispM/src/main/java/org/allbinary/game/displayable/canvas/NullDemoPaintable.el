;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.displayable.canvas

(defclass NullDemoPaintable (JObject)
  ())

(JR.registerInterfaces (quote NullDemoPaintable) (quote (DemoPaintableInterface )))

(defvar NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE :jnone)
(defun NullDemoPaintable.jstatic_NULL_DEMO_PAINTABLE ()
  (when (eq NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE :jnone) (setq NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE nil) (setq NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE (NullDemoPaintable.jnew_0)))
  NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE)
(defun NullDemoPaintable.jset_NULL_DEMO_PAINTABLE (value) (setq NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE value))
(gv-define-simple-setter NullDemoPaintable.jstatic_NULL_DEMO_PAINTABLE NullDemoPaintable.jset_NULL_DEMO_PAINTABLE)

(defun NullDemoPaintable.jnew_0 ()
  (let ((this (make-instance 'NullDemoPaintable)))
    (NullDemoPaintable.jinit_0 this)
    this))

(defun NullDemoPaintable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_showGamePaintable_0) (cl-defgeneric jm_showGamePaintable_0 (this)))
(cl-defmethod jm_showGamePaintable_0 ((this NullDemoPaintable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullDemoPaintable" "DemoPaintableInterface")


(JR.classPackage "NullDemoPaintable" "org.allbinary.game.displayable.canvas")

