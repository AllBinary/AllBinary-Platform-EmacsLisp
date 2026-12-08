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
;;;; package org.allbinary.input.media.image.capture

(defclass ProcessingFrameIndexFactory (JObject)
  ())

(defvar ProcessingFrameIndexFactory.jcell_currentFrame :jnone)
(defun ProcessingFrameIndexFactory.jstatic_currentFrame ()
  (when (eq ProcessingFrameIndexFactory.jcell_currentFrame :jnone) (setq ProcessingFrameIndexFactory.jcell_currentFrame 0) (setq ProcessingFrameIndexFactory.jcell_currentFrame 0))
  ProcessingFrameIndexFactory.jcell_currentFrame)
(defun ProcessingFrameIndexFactory.jset_currentFrame (value) (setq ProcessingFrameIndexFactory.jcell_currentFrame value))
(gv-define-simple-setter ProcessingFrameIndexFactory.jstatic_currentFrame ProcessingFrameIndexFactory.jset_currentFrame)

    
(defun ProcessingFrameIndexFactory.jnew_0 ()
  (let ((this (make-instance 'ProcessingFrameIndexFactory)))
    (ProcessingFrameIndexFactory.jinit_0 this)
    this))

(defun ProcessingFrameIndexFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ProcessingFrameIndexFactory.jm_next_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (prog1 (ProcessingFrameIndexFactory.jstatic_currentFrame) (setf (ProcessingFrameIndexFactory.jstatic_currentFrame) (JR.i64 (+ (ProcessingFrameIndexFactory.jstatic_currentFrame) 1))))))))


(JR.classPackage "ProcessingFrameIndexFactory" "org.allbinary.input.media.image.capture")

