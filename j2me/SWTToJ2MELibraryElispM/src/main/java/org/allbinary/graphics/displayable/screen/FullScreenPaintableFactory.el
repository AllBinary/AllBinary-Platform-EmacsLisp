;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.graphics.displayable.screen

(defclass FullScreenPaintableFactory (JObject)
  ((f_paintable :initform nil)))

(defvar FullScreenPaintableFactory.jcell_instance :jnone)
(defun FullScreenPaintableFactory.jstatic_instance ()
  (when (eq FullScreenPaintableFactory.jcell_instance :jnone) (setq FullScreenPaintableFactory.jcell_instance nil) (setq FullScreenPaintableFactory.jcell_instance (FullScreenPaintableFactory.jnew_0)))
  FullScreenPaintableFactory.jcell_instance)
(defun FullScreenPaintableFactory.jset_instance (value) (setq FullScreenPaintableFactory.jcell_instance value))
(gv-define-simple-setter FullScreenPaintableFactory.jstatic_instance FullScreenPaintableFactory.jset_instance)

(defun FullScreenPaintableFactory.jnew_0 ()
  (let ((this (make-instance 'FullScreenPaintableFactory)))
    (FullScreenPaintableFactory.jinit_0 this)
    this))

(defun FullScreenPaintableFactory.jinit_0 (this)
    (setf (slot-value this 'f_paintable) (FullScreenPaintable.jm_getInstance_0))
  this)

    
(defun FullScreenPaintableFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FullScreenPaintableFactory.jstatic_instance)))))


(JR.classPackage "FullScreenPaintableFactory" "org.allbinary.graphics.displayable.screen")

