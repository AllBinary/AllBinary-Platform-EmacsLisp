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
;;;; package org.allbinary.game.part

(defclass PartInterfaceUtil (JObject)
  ())

(defvar PartInterfaceUtil.jcell_SINGLETON :jnone)
(defun PartInterfaceUtil.jstatic_SINGLETON ()
  (when (eq PartInterfaceUtil.jcell_SINGLETON :jnone) (setq PartInterfaceUtil.jcell_SINGLETON nil) (setq PartInterfaceUtil.jcell_SINGLETON (JR.newArray nil 0)))
  PartInterfaceUtil.jcell_SINGLETON)
(defun PartInterfaceUtil.jset_SINGLETON (value) (setq PartInterfaceUtil.jcell_SINGLETON value))
(gv-define-simple-setter PartInterfaceUtil.jstatic_SINGLETON PartInterfaceUtil.jset_SINGLETON)

(defun PartInterfaceUtil.jnew_0 ()
  (let ((this (make-instance 'PartInterfaceUtil)))
    (PartInterfaceUtil.jinit_0 this)
    this))

(defun PartInterfaceUtil.jinit_0 (this)
  this)

    
(defun PartInterfaceUtil.jm_getZeroArray_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PartInterfaceUtil.jstatic_SINGLETON)))))


(JR.classPackage "PartInterfaceUtil" "org.allbinary.game.part")

