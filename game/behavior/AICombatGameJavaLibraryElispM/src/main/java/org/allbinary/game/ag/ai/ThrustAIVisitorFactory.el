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
;;;; package org.allbinary.game.ag.ai

(defclass ThrustAIVisitorFactory (JObject)
  ())

(defvar ThrustAIVisitorFactory.jcell_instance :jnone)
(defun ThrustAIVisitorFactory.jstatic_instance ()
  (when (eq ThrustAIVisitorFactory.jcell_instance :jnone) (setq ThrustAIVisitorFactory.jcell_instance nil) (setq ThrustAIVisitorFactory.jcell_instance (ThrustAIVisitor.jnew_0)))
  ThrustAIVisitorFactory.jcell_instance)
(defun ThrustAIVisitorFactory.jset_instance (value) (setq ThrustAIVisitorFactory.jcell_instance value))
(gv-define-simple-setter ThrustAIVisitorFactory.jstatic_instance ThrustAIVisitorFactory.jset_instance)

(defun ThrustAIVisitorFactory.jnew_0 ()
  (let ((this (make-instance 'ThrustAIVisitorFactory)))
    (ThrustAIVisitorFactory.jinit_0 this)
    this))

(defun ThrustAIVisitorFactory.jinit_0 (this)
  this)

    
(defun ThrustAIVisitorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThrustAIVisitorFactory.jstatic_instance)))))


(JR.classPackage "ThrustAIVisitorFactory" "org.allbinary.game.ag.ai")

