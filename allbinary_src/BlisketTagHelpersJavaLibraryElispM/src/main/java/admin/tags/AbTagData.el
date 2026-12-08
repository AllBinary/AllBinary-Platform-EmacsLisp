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
;;;; package admin.tags

(defclass AbTagData (JObject)
  ())

(defvar AbTagData.jcell_PARENT :jnone)
(defun AbTagData.jstatic_PARENT ()
  (when (eq AbTagData.jcell_PARENT :jnone) (setq AbTagData.jcell_PARENT nil) (setq AbTagData.jcell_PARENT "TAG_PARENT"))
  AbTagData.jcell_PARENT)
(defun AbTagData.jset_PARENT (value) (setq AbTagData.jcell_PARENT value))
(gv-define-simple-setter AbTagData.jstatic_PARENT AbTagData.jset_PARENT)

    
(defun AbTagData.jnew_0 ()
  (let ((this (make-instance 'AbTagData)))
    (AbTagData.jinit_0 this)
    this))

(defun AbTagData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AbTagData" "admin.tags")

