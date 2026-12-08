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
;;;; package org.allbinary.media.image

(defclass ImageSwtUtil (JObject)
  ())

(defvar ImageSwtUtil.jcell_instance :jnone)
(defun ImageSwtUtil.jstatic_instance ()
  (when (eq ImageSwtUtil.jcell_instance :jnone) (setq ImageSwtUtil.jcell_instance nil) (setq ImageSwtUtil.jcell_instance (ImageSwtUtil.jnew_0)))
  ImageSwtUtil.jcell_instance)
(defun ImageSwtUtil.jset_instance (value) (setq ImageSwtUtil.jcell_instance value))
(gv-define-simple-setter ImageSwtUtil.jstatic_instance ImageSwtUtil.jset_instance)

(defun ImageSwtUtil.jnew_0 ()
  (let ((this (make-instance 'ImageSwtUtil)))
    (ImageSwtUtil.jinit_0 this)
    this))

(defun ImageSwtUtil.jinit_0 (this)
  this)

    
(defun ImageSwtUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageSwtUtil.jstatic_instance)))))


(JR.classPackage "ImageSwtUtil" "org.allbinary.media.image")

