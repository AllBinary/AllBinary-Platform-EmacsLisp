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
;;;; package org.allbinary.logic.io.path

(defclass AbPathUtil (JObject)
  ((f_NO_ABPATH :initform nil)))

(defvar AbPathUtil.jcell_instance :jnone)
(defun AbPathUtil.jstatic_instance ()
  (when (eq AbPathUtil.jcell_instance :jnone) (setq AbPathUtil.jcell_instance nil) (setq AbPathUtil.jcell_instance (AbPathUtil.jnew_0)))
  AbPathUtil.jcell_instance)
(defun AbPathUtil.jset_instance (value) (setq AbPathUtil.jcell_instance value))
(gv-define-simple-setter AbPathUtil.jstatic_instance AbPathUtil.jset_instance)

(defun AbPathUtil.jnew_0 ()
  (let ((this (make-instance 'AbPathUtil)))
    (AbPathUtil.jinit_0 this)
    this))

(defun AbPathUtil.jinit_0 (this)
    (setf (slot-value this 'f_NO_ABPATH) (AbPath.jm_createAbPath_0))
  this)

    
(defun AbPathUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPathUtil.jstatic_instance)))))


(JR.classPackage "AbPathUtil" "org.allbinary.logic.io.path")

