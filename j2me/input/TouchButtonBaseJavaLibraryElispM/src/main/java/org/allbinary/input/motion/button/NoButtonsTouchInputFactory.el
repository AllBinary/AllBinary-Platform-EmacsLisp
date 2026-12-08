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

(defclass NoButtonsTouchInputFactory (JObject)
  ())

(defvar NoButtonsTouchInputFactory.jcell_instance :jnone)
(defun NoButtonsTouchInputFactory.jstatic_instance ()
  (when (eq NoButtonsTouchInputFactory.jcell_instance :jnone) (setq NoButtonsTouchInputFactory.jcell_instance nil) (setq NoButtonsTouchInputFactory.jcell_instance (BaseTouchInput.jnew_0)))
  NoButtonsTouchInputFactory.jcell_instance)
(defun NoButtonsTouchInputFactory.jset_instance (value) (setq NoButtonsTouchInputFactory.jcell_instance value))
(gv-define-simple-setter NoButtonsTouchInputFactory.jstatic_instance NoButtonsTouchInputFactory.jset_instance)

(defun NoButtonsTouchInputFactory.jnew_0 ()
  (let ((this (make-instance 'NoButtonsTouchInputFactory)))
    (NoButtonsTouchInputFactory.jinit_0 this)
    this))

(defun NoButtonsTouchInputFactory.jinit_0 (this)
  this)

    
(defun NoButtonsTouchInputFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoButtonsTouchInputFactory.jstatic_instance)))))


(JR.classPackage "NoButtonsTouchInputFactory" "org.allbinary.input.motion.button")

