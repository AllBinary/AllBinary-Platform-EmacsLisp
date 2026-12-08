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

(defclass ColorsData (JObject)
  ((f_NAME :initform nil)))

(defvar ColorsData.jcell_instance :jnone)
(defun ColorsData.jstatic_instance ()
  (when (eq ColorsData.jcell_instance :jnone) (setq ColorsData.jcell_instance nil) (setq ColorsData.jcell_instance (ColorsData.jnew_0)))
  ColorsData.jcell_instance)
(defun ColorsData.jset_instance (value) (setq ColorsData.jcell_instance value))
(gv-define-simple-setter ColorsData.jstatic_instance ColorsData.jset_instance)

    
(defun ColorsData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorsData.jstatic_instance)))))

    
(defun ColorsData.jnew_0 ()
  (let ((this (make-instance 'ColorsData)))
    (ColorsData.jinit_0 this)
    this))

(defun ColorsData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "COLORS_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ColorsData" "org.allbinary.logic.visual.dhtml.style.color")

