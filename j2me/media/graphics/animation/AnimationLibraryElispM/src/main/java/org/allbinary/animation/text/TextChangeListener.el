;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.animation.text

(defclass TextChangeListener (JObject)
  ())

(defvar TextChangeListener.jcell_instance :jnone)
(defun TextChangeListener.jstatic_instance ()
  (when (eq TextChangeListener.jcell_instance :jnone) (setq TextChangeListener.jcell_instance nil) (setq TextChangeListener.jcell_instance (TextChangeListener.jnew_0)))
  TextChangeListener.jcell_instance)
(defun TextChangeListener.jset_instance (value) (setq TextChangeListener.jcell_instance value))
(gv-define-simple-setter TextChangeListener.jstatic_instance TextChangeListener.jset_instance)

(defun TextChangeListener.jnew_0 ()
  (let ((this (make-instance 'TextChangeListener)))
    (TextChangeListener.jinit_0 this)
    this))

(defun TextChangeListener.jinit_0 (this)
  this)

    
(defun TextChangeListener.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TextChangeListener.jstatic_instance)))))

    
(unless (fboundp 'jm_onMeasure_0) (cl-defgeneric jm_onMeasure_0 (this)))
(cl-defmethod jm_onMeasure_0 ((this TextChangeListener))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "TextChangeListener" "org.allbinary.animation.text")

