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
;;;; package org.allbinary.media.graphics.geography.map

(defclass PathData (JObject)
  ((f_OFFSET :initform 0)))

(defvar PathData.jcell_instance :jnone)
(defun PathData.jstatic_instance ()
  (when (eq PathData.jcell_instance :jnone) (setq PathData.jcell_instance nil) (setq PathData.jcell_instance (PathData.jnew_0)))
  PathData.jcell_instance)
(defun PathData.jset_instance (value) (setq PathData.jcell_instance value))
(gv-define-simple-setter PathData.jstatic_instance PathData.jset_instance)

(defun PathData.jnew_0 ()
  (let ((this (make-instance 'PathData)))
    (PathData.jinit_0 this)
    this))

(defun PathData.jinit_0 (this)
    (setf (slot-value this 'f_OFFSET) 400)
  this)

    
(defun PathData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathData.jstatic_instance)))))


(JR.classPackage "PathData" "org.allbinary.media.graphics.geography.map")

