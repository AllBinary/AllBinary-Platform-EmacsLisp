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
;;;; package org.allbinary.animation.caption

(defclass CaptionResources (JObject)
  ())

(defvar CaptionResources.jcell_RESOURCE :jnone)
(defun CaptionResources.jstatic_RESOURCE ()
  (when (eq CaptionResources.jcell_RESOURCE :jnone) (setq CaptionResources.jcell_RESOURCE nil) (setq CaptionResources.jcell_RESOURCE "/character_message_bubbled_box.png"))
  CaptionResources.jcell_RESOURCE)
(defun CaptionResources.jset_RESOURCE (value) (setq CaptionResources.jcell_RESOURCE value))
(gv-define-simple-setter CaptionResources.jstatic_RESOURCE CaptionResources.jset_RESOURCE)

(defun CaptionResources.jnew_0 ()
  (let ((this (make-instance 'CaptionResources)))
    (CaptionResources.jinit_0 this)
    this))

(defun CaptionResources.jinit_0 (this)
  this)


(JR.classPackage "CaptionResources" "org.allbinary.animation.caption")

