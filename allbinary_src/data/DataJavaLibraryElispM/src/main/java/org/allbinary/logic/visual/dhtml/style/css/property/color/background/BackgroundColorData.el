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
;;;; package org.allbinary.logic.visual.dhtml.style.css.property.color.background

(defclass BackgroundColorData (JObject)
  ((f_VALUE :initform nil)))

(defvar BackgroundColorData.jcell_instance :jnone)
(defun BackgroundColorData.jstatic_instance ()
  (when (eq BackgroundColorData.jcell_instance :jnone) (setq BackgroundColorData.jcell_instance nil) (setq BackgroundColorData.jcell_instance (BackgroundColorData.jnew_0)))
  BackgroundColorData.jcell_instance)
(defun BackgroundColorData.jset_instance (value) (setq BackgroundColorData.jcell_instance value))
(gv-define-simple-setter BackgroundColorData.jstatic_instance BackgroundColorData.jset_instance)

    
(defun BackgroundColorData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BackgroundColorData.jstatic_instance)))))

    
(defun BackgroundColorData.jnew_0 ()
  (let ((this (make-instance 'BackgroundColorData)))
    (BackgroundColorData.jinit_0 this)
    this))

(defun BackgroundColorData.jinit_0 (this)
    (setf (slot-value this 'f_VALUE) "background-color")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "BackgroundColorData" "org.allbinary.logic.visual.dhtml.style.css.property.color.background")

