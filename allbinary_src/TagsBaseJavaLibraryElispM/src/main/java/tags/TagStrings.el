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
;;;; package tags

(defclass TagStrings (JObject)
  ((f_DO_START_TAG :initform nil)))

(defvar TagStrings.jcell_instance :jnone)
(defun TagStrings.jstatic_instance ()
  (when (eq TagStrings.jcell_instance :jnone) (setq TagStrings.jcell_instance nil) (setq TagStrings.jcell_instance (TagStrings.jnew_0)))
  TagStrings.jcell_instance)
(defun TagStrings.jset_instance (value) (setq TagStrings.jcell_instance value))
(gv-define-simple-setter TagStrings.jstatic_instance TagStrings.jset_instance)

(defun TagStrings.jnew_0 ()
  (let ((this (make-instance 'TagStrings)))
    (TagStrings.jinit_0 this)
    this))

(defun TagStrings.jinit_0 (this)
    (setf (slot-value this 'f_DO_START_TAG) "doStartTag")
  this)

    
(defun TagStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TagStrings.jstatic_instance)))))


(JR.classPackage "TagStrings" "tags")

