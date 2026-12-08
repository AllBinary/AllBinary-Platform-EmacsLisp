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

(defclass TouchButtonsBuilderFactory (JObject)
  ())

(defvar TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY :jnone)
(defun TouchButtonsBuilderFactory.jstatic_NO_TOUCH_BUTTON_BUILDER_FACTORY ()
  (when (eq TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY :jnone) (setq TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY nil) (setq TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY (TouchButtonsBuilderFactory.jnew_0)))
  TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY)
(defun TouchButtonsBuilderFactory.jset_NO_TOUCH_BUTTON_BUILDER_FACTORY (value) (setq TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY value))
(gv-define-simple-setter TouchButtonsBuilderFactory.jstatic_NO_TOUCH_BUTTON_BUILDER_FACTORY TouchButtonsBuilderFactory.jset_NO_TOUCH_BUTTON_BUILDER_FACTORY)

(defun TouchButtonsBuilderFactory.jnew_0 ()
  (let ((this (make-instance 'TouchButtonsBuilderFactory)))
    (TouchButtonsBuilderFactory.jinit_0 this)
    this))

(defun TouchButtonsBuilderFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this TouchButtonsBuilderFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoButtonsTouchInputFactory.jm_getInstance_0)))))


(JR.classPackage "TouchButtonsBuilderFactory" "org.allbinary.input.motion.button")

