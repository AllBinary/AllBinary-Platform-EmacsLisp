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

(defclass ImageJ2SEUtil (JObject)
  ((f_TRANSPARENT_COLOR :initform nil)))

(defvar ImageJ2SEUtil.jcell_instance :jnone)
(defun ImageJ2SEUtil.jstatic_instance ()
  (when (eq ImageJ2SEUtil.jcell_instance :jnone) (setq ImageJ2SEUtil.jcell_instance nil) (setq ImageJ2SEUtil.jcell_instance (ImageJ2SEUtil.jnew_0)))
  ImageJ2SEUtil.jcell_instance)
(defun ImageJ2SEUtil.jset_instance (value) (setq ImageJ2SEUtil.jcell_instance value))
(gv-define-simple-setter ImageJ2SEUtil.jstatic_instance ImageJ2SEUtil.jset_instance)

(defun ImageJ2SEUtil.jnew_0 ()
  (let ((this (make-instance 'ImageJ2SEUtil)))
    (ImageJ2SEUtil.jinit_0 this)
    this))

(defun ImageJ2SEUtil.jinit_0 (this)
    (setf (slot-value this 'f_TRANSPARENT_COLOR) (Color.jnew_4 0 0 0 0))
  this)

    
(defun ImageJ2SEUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageJ2SEUtil.jstatic_instance)))))


(JR.classPackage "ImageJ2SEUtil" "org.allbinary.media.image")

