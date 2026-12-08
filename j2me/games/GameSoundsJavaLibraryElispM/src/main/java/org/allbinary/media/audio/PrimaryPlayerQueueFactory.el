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

(defclass PrimaryPlayerQueueFactory (JObject)
  ())

(defvar PrimaryPlayerQueueFactory.jcell_SINGLETON :jnone)
(defun PrimaryPlayerQueueFactory.jstatic_SINGLETON ()
  (when (eq PrimaryPlayerQueueFactory.jcell_SINGLETON :jnone) (setq PrimaryPlayerQueueFactory.jcell_SINGLETON nil) (setq PrimaryPlayerQueueFactory.jcell_SINGLETON (PlayerQueue.jnew_1 4)))
  PrimaryPlayerQueueFactory.jcell_SINGLETON)
(defun PrimaryPlayerQueueFactory.jset_SINGLETON (value) (setq PrimaryPlayerQueueFactory.jcell_SINGLETON value))
(gv-define-simple-setter PrimaryPlayerQueueFactory.jstatic_SINGLETON PrimaryPlayerQueueFactory.jset_SINGLETON)

(defun PrimaryPlayerQueueFactory.jnew_0 ()
  (let ((this (make-instance 'PrimaryPlayerQueueFactory)))
    (PrimaryPlayerQueueFactory.jinit_0 this)
    this))

(defun PrimaryPlayerQueueFactory.jinit_0 (this)
  this)

    
(defun PrimaryPlayerQueueFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimaryPlayerQueueFactory.jstatic_SINGLETON)))))


(JR.classPackage "PrimaryPlayerQueueFactory" "org.allbinary.media.audio")

