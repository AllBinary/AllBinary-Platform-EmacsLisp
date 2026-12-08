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

(defclass LastKeyAIVisitorFactory (JObject)
  ())

(defvar LastKeyAIVisitorFactory.jcell_instance :jnone)
(defun LastKeyAIVisitorFactory.jstatic_instance ()
  (when (eq LastKeyAIVisitorFactory.jcell_instance :jnone) (setq LastKeyAIVisitorFactory.jcell_instance nil) (setq LastKeyAIVisitorFactory.jcell_instance (LastKeyAIVisitor.jnew_0)))
  LastKeyAIVisitorFactory.jcell_instance)
(defun LastKeyAIVisitorFactory.jset_instance (value) (setq LastKeyAIVisitorFactory.jcell_instance value))
(gv-define-simple-setter LastKeyAIVisitorFactory.jstatic_instance LastKeyAIVisitorFactory.jset_instance)

(defun LastKeyAIVisitorFactory.jnew_0 ()
  (let ((this (make-instance 'LastKeyAIVisitorFactory)))
    (LastKeyAIVisitorFactory.jinit_0 this)
    this))

(defun LastKeyAIVisitorFactory.jinit_0 (this)
  this)

    
(defun LastKeyAIVisitorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LastKeyAIVisitorFactory.jstatic_instance)))))


(JR.classPackage "LastKeyAIVisitorFactory" "org.allbinary.game.ag.ai")

