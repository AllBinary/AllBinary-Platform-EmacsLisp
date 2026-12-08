;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2009 AllBinary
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
;;;; package org.allbinary.android.input.motion

(defclass NoMotionEventProcessor (MotionEventProcessor)
  ())

(defvar NoMotionEventProcessor.jcell_SINGLETON :jnone)
(defun NoMotionEventProcessor.jstatic_SINGLETON ()
  (when (eq NoMotionEventProcessor.jcell_SINGLETON :jnone) (setq NoMotionEventProcessor.jcell_SINGLETON nil) (setq NoMotionEventProcessor.jcell_SINGLETON (MotionEventProcessor.jnew_0)))
  NoMotionEventProcessor.jcell_SINGLETON)
(defun NoMotionEventProcessor.jset_SINGLETON (value) (setq NoMotionEventProcessor.jcell_SINGLETON value))
(gv-define-simple-setter NoMotionEventProcessor.jstatic_SINGLETON NoMotionEventProcessor.jset_SINGLETON)

(defun NoMotionEventProcessor.jnew_0 ()
  (let ((this (make-instance 'NoMotionEventProcessor)))
    (NoMotionEventProcessor.jinit_0 this)
    this))

(defun NoMotionEventProcessor.jinit_0 (this)
  (JR.superInit "MotionEventProcessor" 0 this)
  this)

    
(defun NoMotionEventProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoMotionEventProcessor.jstatic_SINGLETON)))))
(JR.inheritStatics "NoMotionEventProcessor" "MotionEventProcessor")


(JR.classPackage "NoMotionEventProcessor" "org.allbinary.android.input.motion")

