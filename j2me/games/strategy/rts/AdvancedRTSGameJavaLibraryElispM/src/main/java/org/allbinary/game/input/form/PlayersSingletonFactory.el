;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.input.form

(defclass PlayersSingletonFactory (JObject)
  ())

(defvar PlayersSingletonFactory.jcell_total :jnone)
(defun PlayersSingletonFactory.jstatic_total ()
  (when (eq PlayersSingletonFactory.jcell_total :jnone) (setq PlayersSingletonFactory.jcell_total 0) (setq PlayersSingletonFactory.jcell_total 0))
  PlayersSingletonFactory.jcell_total)
(defun PlayersSingletonFactory.jset_total (value) (setq PlayersSingletonFactory.jcell_total value))
(gv-define-simple-setter PlayersSingletonFactory.jstatic_total PlayersSingletonFactory.jset_total)

(defun PlayersSingletonFactory.jnew_0 ()
  (let ((this (make-instance 'PlayersSingletonFactory)))
    (PlayersSingletonFactory.jinit_0 this)
    this))

(defun PlayersSingletonFactory.jinit_0 (this)
  this)


(JR.classPackage "PlayersSingletonFactory" "org.allbinary.game.input.form")

