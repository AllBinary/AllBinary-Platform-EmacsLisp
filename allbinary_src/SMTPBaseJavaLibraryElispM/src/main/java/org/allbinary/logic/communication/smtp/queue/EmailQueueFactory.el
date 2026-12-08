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
;;;; package org.allbinary.logic.communication.smtp.queue

(defclass EmailQueueFactory (JObject)
  ())

(defvar EmailQueueFactory.jcell_emailQueueInterface :jnone)
(defun EmailQueueFactory.jstatic_emailQueueInterface ()
  (when (eq EmailQueueFactory.jcell_emailQueueInterface :jnone) (setq EmailQueueFactory.jcell_emailQueueInterface nil) (setq EmailQueueFactory.jcell_emailQueueInterface (BasicEmailQueue.jm_getInstance_0)))
  EmailQueueFactory.jcell_emailQueueInterface)
(defun EmailQueueFactory.jset_emailQueueInterface (value) (setq EmailQueueFactory.jcell_emailQueueInterface value))
(gv-define-simple-setter EmailQueueFactory.jstatic_emailQueueInterface EmailQueueFactory.jset_emailQueueInterface)

    
(defun EmailQueueFactory.jnew_0 ()
  (let ((this (make-instance 'EmailQueueFactory)))
    (EmailQueueFactory.jinit_0 this)
    this))

(defun EmailQueueFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun EmailQueueFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EmailQueueFactory.jstatic_emailQueueInterface)))))


(JR.classPackage "EmailQueueFactory" "org.allbinary.logic.communication.smtp.queue")

