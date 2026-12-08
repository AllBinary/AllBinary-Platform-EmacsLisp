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
;;;; package org.allbinary.time

(defclass GameTickTimeDelayHelperFactory (JObject)
  ())

(defvar GameTickTimeDelayHelperFactory.jcell_instance :jnone)
(defun GameTickTimeDelayHelperFactory.jstatic_instance ()
  (when (eq GameTickTimeDelayHelperFactory.jcell_instance :jnone) (setq GameTickTimeDelayHelperFactory.jcell_instance nil) (setq GameTickTimeDelayHelperFactory.jcell_instance (GameTickTimeDelayHelper.jnew_1 (JR.i32 (- 1)))))
  GameTickTimeDelayHelperFactory.jcell_instance)
(defun GameTickTimeDelayHelperFactory.jset_instance (value) (setq GameTickTimeDelayHelperFactory.jcell_instance value))
(gv-define-simple-setter GameTickTimeDelayHelperFactory.jstatic_instance GameTickTimeDelayHelperFactory.jset_instance)

    
(defun GameTickTimeDelayHelperFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameTickTimeDelayHelperFactory.jstatic_instance)))))

    
(defun GameTickTimeDelayHelperFactory.jnew_0 ()
  (let ((this (make-instance 'GameTickTimeDelayHelperFactory)))
    (GameTickTimeDelayHelperFactory.jinit_0 this)
    this))

(defun GameTickTimeDelayHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GameTickTimeDelayHelperFactory" "org.allbinary.time")

