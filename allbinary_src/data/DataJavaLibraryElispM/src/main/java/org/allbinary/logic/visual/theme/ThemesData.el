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

(defclass ThemesData (JObject)
  ((f_NAME :initform nil)))

(defvar ThemesData.jcell_instance :jnone)
(defun ThemesData.jstatic_instance ()
  (when (eq ThemesData.jcell_instance :jnone) (setq ThemesData.jcell_instance nil) (setq ThemesData.jcell_instance (ThemesData.jnew_0)))
  ThemesData.jcell_instance)
(defun ThemesData.jset_instance (value) (setq ThemesData.jcell_instance value))
(gv-define-simple-setter ThemesData.jstatic_instance ThemesData.jset_instance)

    
(defun ThemesData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThemesData.jstatic_instance)))))

    
(defun ThemesData.jnew_0 ()
  (let ((this (make-instance 'ThemesData)))
    (ThemesData.jinit_0 this)
    this))

(defun ThemesData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "THEMES_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ThemesData" "org.allbinary.logic.visual.theme")

