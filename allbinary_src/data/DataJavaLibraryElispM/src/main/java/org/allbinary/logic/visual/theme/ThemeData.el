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
;;;; package org.allbinary.logic.visual.theme

(defclass ThemeData (JObject)
  ((f_NAME :initform nil)
   (f_PATH :initform nil)
   (f_PREVIEW_IMAGE_NAME :initform nil)
   (f_PREVIEW_IMAGE_PATH :initform nil)))

(defvar ThemeData.jcell_instance :jnone)
(defun ThemeData.jstatic_instance ()
  (when (eq ThemeData.jcell_instance :jnone) (setq ThemeData.jcell_instance nil) (setq ThemeData.jcell_instance (ThemeData.jnew_0)))
  ThemeData.jcell_instance)
(defun ThemeData.jset_instance (value) (setq ThemeData.jcell_instance value))
(gv-define-simple-setter ThemeData.jstatic_instance ThemeData.jset_instance)

    
(defun ThemeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThemeData.jstatic_instance)))))

    
(defun ThemeData.jnew_0 ()
  (let ((this (make-instance 'ThemeData)))
    (ThemeData.jinit_0 this)
    this))

(defun ThemeData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "THEME_NAME")
    (setf (slot-value this 'f_PATH) "THEME_PATH")
    (setf (slot-value this 'f_PREVIEW_IMAGE_NAME) "THEME_PREVIEW_IMAGE_NAME")
    (setf (slot-value this 'f_PREVIEW_IMAGE_PATH) "THEME_PREVIEW_IMAGE_PATH")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ThemeData" "org.allbinary.logic.visual.theme")

