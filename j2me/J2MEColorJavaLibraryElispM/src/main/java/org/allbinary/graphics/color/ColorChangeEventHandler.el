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
;;;; package org.allbinary.graphics.color

(defclass ColorChangeEventHandler (BasicEventHandler)
  ())

(defvar ColorChangeEventHandler.jcell_eventHandler :jnone)
(defun ColorChangeEventHandler.jstatic_eventHandler ()
  (when (eq ColorChangeEventHandler.jcell_eventHandler :jnone) (setq ColorChangeEventHandler.jcell_eventHandler nil) (setq ColorChangeEventHandler.jcell_eventHandler (ColorChangeEventHandler.jnew_0)))
  ColorChangeEventHandler.jcell_eventHandler)
(defun ColorChangeEventHandler.jset_eventHandler (value) (setq ColorChangeEventHandler.jcell_eventHandler value))
(gv-define-simple-setter ColorChangeEventHandler.jstatic_eventHandler ColorChangeEventHandler.jset_eventHandler)

    
(defun ColorChangeEventHandler.jnew_0 ()
  (let ((this (make-instance 'ColorChangeEventHandler)))
    (ColorChangeEventHandler.jinit_0 this)
    this))

(defun ColorChangeEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ColorChangeEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorChangeEventHandler.jstatic_eventHandler)))))
(JR.inheritStatics "ColorChangeEventHandler" "BasicEventHandler")


(JR.classPackage "ColorChangeEventHandler" "org.allbinary.graphics.color")

