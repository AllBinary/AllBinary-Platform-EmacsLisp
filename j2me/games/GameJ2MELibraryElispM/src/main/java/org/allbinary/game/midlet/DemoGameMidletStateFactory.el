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
;;;; package org.allbinary.game.midlet

(defclass DemoGameMidletStateFactory (JObject)
  ((f_NONE :initform nil)
   (f_START_DEMO :initform nil)
   (f_START_GAME :initform nil)
   (f_START_INPUT_MAPPING :initform nil)))

(defvar DemoGameMidletStateFactory.jcell_STATE :jnone)
(defun DemoGameMidletStateFactory.jstatic_STATE ()
  (when (eq DemoGameMidletStateFactory.jcell_STATE :jnone) (setq DemoGameMidletStateFactory.jcell_STATE nil) (setq DemoGameMidletStateFactory.jcell_STATE (DemoGameMidletStateFactory.jnew_0)))
  DemoGameMidletStateFactory.jcell_STATE)
(defun DemoGameMidletStateFactory.jset_STATE (value) (setq DemoGameMidletStateFactory.jcell_STATE value))
(gv-define-simple-setter DemoGameMidletStateFactory.jstatic_STATE DemoGameMidletStateFactory.jset_STATE)

    
(defun DemoGameMidletStateFactory.jnew_0 ()
  (let ((this (make-instance 'DemoGameMidletStateFactory)))
    (DemoGameMidletStateFactory.jinit_0 this)
    this))

(defun DemoGameMidletStateFactory.jinit_0 (this)
    (setf (slot-value this 'f_NONE) (DemoGameMidletState.jnew_0))
    (setf (slot-value this 'f_START_DEMO) (DemoGameMidletState.jnew_0))
    (setf (slot-value this 'f_START_GAME) (DemoGameMidletState.jnew_0))
    (setf (slot-value this 'f_START_INPUT_MAPPING) (DemoGameMidletState.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DemoGameMidletStateFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DemoGameMidletStateFactory.jstatic_STATE)))))


(JR.classPackage "DemoGameMidletStateFactory" "org.allbinary.game.midlet")

