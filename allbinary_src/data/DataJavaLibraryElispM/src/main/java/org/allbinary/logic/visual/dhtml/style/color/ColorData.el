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
;;;; package org.allbinary.logic.visual.dhtml.style.color

(defclass ColorData (JObject)
  ((f_NAME :initform nil)))

(defvar ColorData.jcell_instance :jnone)
(defun ColorData.jstatic_instance ()
  (when (eq ColorData.jcell_instance :jnone) (setq ColorData.jcell_instance nil) (setq ColorData.jcell_instance (ColorData.jnew_0)))
  ColorData.jcell_instance)
(defun ColorData.jset_instance (value) (setq ColorData.jcell_instance value))
(gv-define-simple-setter ColorData.jstatic_instance ColorData.jset_instance)

    
(defun ColorData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorData.jstatic_instance)))))

    
(defun ColorData.jnew_0 ()
  (let ((this (make-instance 'ColorData)))
    (ColorData.jinit_0 this)
    this))

(defun ColorData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "COLOR_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ColorData" "org.allbinary.logic.visual.dhtml.style.color")

