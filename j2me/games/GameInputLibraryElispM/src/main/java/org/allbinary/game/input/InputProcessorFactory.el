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
;;;; package org.allbinary.game.input

(defclass InputProcessorFactory (JObject)
  ((f_inputProcessor :initform nil)))

(defvar InputProcessorFactory.jcell_instance :jnone)
(defun InputProcessorFactory.jstatic_instance ()
  (when (eq InputProcessorFactory.jcell_instance :jnone) (setq InputProcessorFactory.jcell_instance nil) (setq InputProcessorFactory.jcell_instance (InputProcessorFactory.jnew_0)))
  InputProcessorFactory.jcell_instance)
(defun InputProcessorFactory.jset_instance (value) (setq InputProcessorFactory.jcell_instance value))
(gv-define-simple-setter InputProcessorFactory.jstatic_instance InputProcessorFactory.jset_instance)

(defun InputProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'InputProcessorFactory)))
    (InputProcessorFactory.jinit_0 this)
    this))

(defun InputProcessorFactory.jinit_0 (this)
    (setf (slot-value this 'f_inputProcessor) (InputProcessor.jnew_0))
  this)

    
(defun InputProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputProcessorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInputProcessor_0) (cl-defgeneric jm_getInputProcessor_0 (this)))
(cl-defmethod jm_getInputProcessor_0 ((this InputProcessorFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputProcessor)))))


(JR.classPackage "InputProcessorFactory" "org.allbinary.game.input")

