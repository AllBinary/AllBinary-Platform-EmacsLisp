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
;;;; package org.allbinary.media.audio

(defclass SecondaryPlayerQueueFactory (JObject)
  ())

(defvar SecondaryPlayerQueueFactory.jcell_SINGLETON :jnone)
(defun SecondaryPlayerQueueFactory.jstatic_SINGLETON ()
  (when (eq SecondaryPlayerQueueFactory.jcell_SINGLETON :jnone) (setq SecondaryPlayerQueueFactory.jcell_SINGLETON nil) (setq SecondaryPlayerQueueFactory.jcell_SINGLETON (PlayerQueue.jnew_1 4)))
  SecondaryPlayerQueueFactory.jcell_SINGLETON)
(defun SecondaryPlayerQueueFactory.jset_SINGLETON (value) (setq SecondaryPlayerQueueFactory.jcell_SINGLETON value))
(gv-define-simple-setter SecondaryPlayerQueueFactory.jstatic_SINGLETON SecondaryPlayerQueueFactory.jset_SINGLETON)

(defun SecondaryPlayerQueueFactory.jnew_0 ()
  (let ((this (make-instance 'SecondaryPlayerQueueFactory)))
    (SecondaryPlayerQueueFactory.jinit_0 this)
    this))

(defun SecondaryPlayerQueueFactory.jinit_0 (this)
  this)

    
(defun SecondaryPlayerQueueFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SecondaryPlayerQueueFactory.jstatic_SINGLETON)))))


(JR.classPackage "SecondaryPlayerQueueFactory" "org.allbinary.media.audio")

