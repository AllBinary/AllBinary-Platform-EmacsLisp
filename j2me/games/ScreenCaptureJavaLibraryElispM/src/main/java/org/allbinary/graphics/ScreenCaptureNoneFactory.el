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
;;;; package org.allbinary.graphics

(defclass ScreenCaptureNoneFactory (JObject)
  ())

(defvar ScreenCaptureNoneFactory.jcell_instance :jnone)
(defun ScreenCaptureNoneFactory.jstatic_instance ()
  (when (eq ScreenCaptureNoneFactory.jcell_instance :jnone) (setq ScreenCaptureNoneFactory.jcell_instance nil) (setq ScreenCaptureNoneFactory.jcell_instance (ScreenCapture.jnew_0)))
  ScreenCaptureNoneFactory.jcell_instance)
(defun ScreenCaptureNoneFactory.jset_instance (value) (setq ScreenCaptureNoneFactory.jcell_instance value))
(gv-define-simple-setter ScreenCaptureNoneFactory.jstatic_instance ScreenCaptureNoneFactory.jset_instance)

(defun ScreenCaptureNoneFactory.jnew_0 ()
  (let ((this (make-instance 'ScreenCaptureNoneFactory)))
    (ScreenCaptureNoneFactory.jinit_0 this)
    this))

(defun ScreenCaptureNoneFactory.jinit_0 (this)
  this)

    
(defun ScreenCaptureNoneFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScreenCaptureNoneFactory.jstatic_instance)))))


(JR.classPackage "ScreenCaptureNoneFactory" "org.allbinary.graphics")

