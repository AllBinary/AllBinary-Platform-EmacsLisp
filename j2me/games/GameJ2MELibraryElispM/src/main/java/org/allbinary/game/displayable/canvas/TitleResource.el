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
;;;; package org.allbinary.game.displayable.canvas

(defclass TitleResource (JObject)
  ())

(defvar TitleResource.jcell_RESOURCE_TITLE :jnone)
(defun TitleResource.jstatic_RESOURCE_TITLE ()
  (when (eq TitleResource.jcell_RESOURCE_TITLE :jnone) (setq TitleResource.jcell_RESOURCE_TITLE nil) (setq TitleResource.jcell_RESOURCE_TITLE "/title_sprite_100_by_100.png"))
  TitleResource.jcell_RESOURCE_TITLE)
(defun TitleResource.jset_RESOURCE_TITLE (value) (setq TitleResource.jcell_RESOURCE_TITLE value))
(gv-define-simple-setter TitleResource.jstatic_RESOURCE_TITLE TitleResource.jset_RESOURCE_TITLE)

(defun TitleResource.jnew_0 ()
  (let ((this (make-instance 'TitleResource)))
    (TitleResource.jinit_0 this)
    this))

(defun TitleResource.jinit_0 (this)
  this)


(JR.classPackage "TitleResource" "org.allbinary.game.displayable.canvas")

