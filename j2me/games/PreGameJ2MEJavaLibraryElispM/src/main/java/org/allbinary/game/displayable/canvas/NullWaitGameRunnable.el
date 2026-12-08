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
;;;; package org.allbinary.game.displayable.canvas

(defclass NullWaitGameRunnable (GameRunnable)
  ())

(defvar NullWaitGameRunnable.jcell_instance :jnone)
(defun NullWaitGameRunnable.jstatic_instance ()
  (when (eq NullWaitGameRunnable.jcell_instance :jnone) (setq NullWaitGameRunnable.jcell_instance nil) (setq NullWaitGameRunnable.jcell_instance (NullWaitGameRunnable.jnew_0)))
  NullWaitGameRunnable.jcell_instance)
(defun NullWaitGameRunnable.jset_instance (value) (setq NullWaitGameRunnable.jcell_instance value))
(gv-define-simple-setter NullWaitGameRunnable.jstatic_instance NullWaitGameRunnable.jset_instance)

(defun NullWaitGameRunnable.jnew_0 ()
  (let ((this (make-instance 'NullWaitGameRunnable)))
    (NullWaitGameRunnable.jinit_0 this)
    this))

(defun NullWaitGameRunnable.jinit_0 (this)
  (JR.superInit "GameRunnable" 0 this)
  this)

    
(defun NullWaitGameRunnable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullWaitGameRunnable.jstatic_instance)))))
(JR.inheritStatics "NullWaitGameRunnable" "GameRunnable")


(JR.classPackage "NullWaitGameRunnable" "org.allbinary.game.displayable.canvas")

