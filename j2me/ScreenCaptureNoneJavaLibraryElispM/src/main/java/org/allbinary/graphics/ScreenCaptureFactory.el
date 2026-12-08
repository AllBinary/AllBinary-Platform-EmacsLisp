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

(defclass ScreenCaptureFactory (JObject)
  ())

(defvar ScreenCaptureFactory.jcell_instance :jnone)
(defun ScreenCaptureFactory.jstatic_instance ()
  (when (eq ScreenCaptureFactory.jcell_instance :jnone) (setq ScreenCaptureFactory.jcell_instance nil) (setq ScreenCaptureFactory.jcell_instance (ScreenCaptureNoneFactory.jm_getInstance_0)))
  ScreenCaptureFactory.jcell_instance)
(defun ScreenCaptureFactory.jset_instance (value) (setq ScreenCaptureFactory.jcell_instance value))
(gv-define-simple-setter ScreenCaptureFactory.jstatic_instance ScreenCaptureFactory.jset_instance)

(defun ScreenCaptureFactory.jnew_0 ()
  (let ((this (make-instance 'ScreenCaptureFactory)))
    (ScreenCaptureFactory.jinit_0 this)
    this))

(defun ScreenCaptureFactory.jinit_0 (this)
  this)

    
(defun ScreenCaptureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScreenCaptureFactory.jstatic_instance)))))


(JR.classPackage "ScreenCaptureFactory" "org.allbinary.graphics")

