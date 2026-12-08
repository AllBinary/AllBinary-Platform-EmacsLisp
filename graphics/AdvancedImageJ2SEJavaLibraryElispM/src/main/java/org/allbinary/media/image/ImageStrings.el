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

(defclass ImageStrings (JObject)
  ((f_PNG :initform nil)
   (f_PNG_EXTENSION :initform nil)))

(defvar ImageStrings.jcell_instance :jnone)
(defun ImageStrings.jstatic_instance ()
  (when (eq ImageStrings.jcell_instance :jnone) (setq ImageStrings.jcell_instance nil) (setq ImageStrings.jcell_instance (ImageStrings.jnew_0)))
  ImageStrings.jcell_instance)
(defun ImageStrings.jset_instance (value) (setq ImageStrings.jcell_instance value))
(gv-define-simple-setter ImageStrings.jstatic_instance ImageStrings.jset_instance)

(defun ImageStrings.jnew_0 ()
  (let ((this (make-instance 'ImageStrings)))
    (ImageStrings.jinit_0 this)
    this))

(defun ImageStrings.jinit_0 (this)
    (setf (slot-value this 'f_PNG) "PNG")
    (setf (slot-value this 'f_PNG_EXTENSION) ".png")
  this)

    
(defun ImageStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageStrings.jstatic_instance)))))


(JR.classPackage "ImageStrings" "org.allbinary.media.image")

