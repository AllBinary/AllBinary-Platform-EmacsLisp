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
;;;; package org.allbinary.logic.io.path

(defclass AbPathData (JObject)
  ((f_EXTENSION_SEP :initform nil)
   (f_SEPARATORCHAR :initform 0)
   (f_SEPARATOR :initform nil)))

(defvar AbPathData.jcell_instance :jnone)
(defun AbPathData.jstatic_instance ()
  (when (eq AbPathData.jcell_instance :jnone) (setq AbPathData.jcell_instance nil) (setq AbPathData.jcell_instance (AbPathData.jnew_0)))
  AbPathData.jcell_instance)
(defun AbPathData.jset_instance (value) (setq AbPathData.jcell_instance value))
(gv-define-simple-setter AbPathData.jstatic_instance AbPathData.jset_instance)

    
(defun AbPathData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPathData.jstatic_instance)))))

    
(defun AbPathData.jnew_0 ()
  (let ((this (make-instance 'AbPathData)))
    (AbPathData.jinit_0 this)
    this))

(defun AbPathData.jinit_0 (this)
    (setf (slot-value this 'f_EXTENSION_SEP) (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD))
    (setf (slot-value this 'f_SEPARATORCHAR) ?\/)
    (setf (slot-value this 'f_SEPARATOR) (slot-value (CommonSeps.jm_getInstance_0) 'f_FORWARD_SLASH))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AbPathData" "org.allbinary.logic.io.path")

