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
;;;; package org.allbinary.layer

(defclass LayerManagerNoDebug (LayerManagerLoggingBase)
  ())

(defvar LayerManagerNoDebug.jcell_instance :jnone)
(defun LayerManagerNoDebug.jstatic_instance ()
  (when (eq LayerManagerNoDebug.jcell_instance :jnone) (setq LayerManagerNoDebug.jcell_instance nil) (setq LayerManagerNoDebug.jcell_instance (LayerManagerNoDebug.jnew_0)))
  LayerManagerNoDebug.jcell_instance)
(defun LayerManagerNoDebug.jset_instance (value) (setq LayerManagerNoDebug.jcell_instance value))
(gv-define-simple-setter LayerManagerNoDebug.jstatic_instance LayerManagerNoDebug.jset_instance)

(defun LayerManagerNoDebug.jnew_0 ()
  (let ((this (make-instance 'LayerManagerNoDebug)))
    (LayerManagerNoDebug.jinit_0 this)
    this))

(defun LayerManagerNoDebug.jinit_0 (this)
  (JR.superInit "LayerManagerLoggingBase" 0 this)
  this)

    
(defun LayerManagerNoDebug.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerManagerNoDebug.jstatic_instance)))))
(JR.inheritStatics "LayerManagerNoDebug" "LayerManagerLoggingBase")


(JR.classPackage "LayerManagerNoDebug" "org.allbinary.layer")

