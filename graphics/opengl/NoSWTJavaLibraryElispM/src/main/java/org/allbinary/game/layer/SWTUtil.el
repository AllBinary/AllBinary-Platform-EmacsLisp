;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass SWTUtil (JObject)
  ())

(defvar SWTUtil.jcell_isSWT :jnone)
(defun SWTUtil.jstatic_isSWT ()
  (when (eq SWTUtil.jcell_isSWT :jnone) (setq SWTUtil.jcell_isSWT nil) (setq SWTUtil.jcell_isSWT nil))
  SWTUtil.jcell_isSWT)
(defun SWTUtil.jset_isSWT (value) (setq SWTUtil.jcell_isSWT value))
(gv-define-simple-setter SWTUtil.jstatic_isSWT SWTUtil.jset_isSWT)

(defvar SWTUtil.jcell_SWT :jnone)
(defun SWTUtil.jstatic_SWT ()
  (when (eq SWTUtil.jcell_SWT :jnone) (setq SWTUtil.jcell_SWT nil) (setq SWTUtil.jcell_SWT "SWT"))
  SWTUtil.jcell_SWT)
(defun SWTUtil.jset_SWT (value) (setq SWTUtil.jcell_SWT value))
(gv-define-simple-setter SWTUtil.jstatic_SWT SWTUtil.jset_SWT)

(defun SWTUtil.jnew_0 ()
  (let ((this (make-instance 'SWTUtil)))
    (SWTUtil.jinit_0 this)
    this))

(defun SWTUtil.jinit_0 (this)
  this)


(JR.classPackage "SWTUtil" "org.allbinary.game.layer")

