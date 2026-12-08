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
;;;; package org.allbinary.view

(defclass NullEmulatorView (JObject)
  ())

(JR.registerInterfaces (quote NullEmulatorView) (quote (EmulatorViewInterface )))

(defvar NullEmulatorView.jcell_NULL_EMULATOR_VIEW :jnone)
(defun NullEmulatorView.jstatic_NULL_EMULATOR_VIEW ()
  (when (eq NullEmulatorView.jcell_NULL_EMULATOR_VIEW :jnone) (setq NullEmulatorView.jcell_NULL_EMULATOR_VIEW nil) (setq NullEmulatorView.jcell_NULL_EMULATOR_VIEW (NullEmulatorView.jnew_0)))
  NullEmulatorView.jcell_NULL_EMULATOR_VIEW)
(defun NullEmulatorView.jset_NULL_EMULATOR_VIEW (value) (setq NullEmulatorView.jcell_NULL_EMULATOR_VIEW value))
(gv-define-simple-setter NullEmulatorView.jstatic_NULL_EMULATOR_VIEW NullEmulatorView.jset_NULL_EMULATOR_VIEW)

(defun NullEmulatorView.jnew_0 ()
  (let ((this (make-instance 'NullEmulatorView)))
    (NullEmulatorView.jinit_0 this)
    this))

(defun NullEmulatorView.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setMidlet_1) (cl-defgeneric jm_setMidlet_1 (this p1)))
(cl-defmethod jm_setMidlet_1 ((this NullEmulatorView) l_midlet)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEmulatorInitComplete_1) (cl-defgeneric jm_onEmulatorInitComplete_1 (this p1)))
(cl-defmethod jm_onEmulatorInitComplete_1 ((this NullEmulatorView) l_midletActivity)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSetDisplayable_1) (cl-defgeneric jm_onSetDisplayable_1 (this p1)))
(cl-defmethod jm_onSetDisplayable_1 ((this NullEmulatorView) l_displayable)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullEmulatorView" "EmulatorViewInterface")


(JR.classPackage "NullEmulatorView" "org.allbinary.view")

