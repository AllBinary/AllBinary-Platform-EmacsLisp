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
;;;; package org.allbinary.android.view

(defclass AllBinaryRenderer (JObject)
  ())

(defvar AllBinaryRenderer.jcell_instance :jnone)
(defun AllBinaryRenderer.jstatic_instance ()
  (when (eq AllBinaryRenderer.jcell_instance :jnone) (setq AllBinaryRenderer.jcell_instance nil) (setq AllBinaryRenderer.jcell_instance (AllBinaryRenderer.jnew_0)))
  AllBinaryRenderer.jcell_instance)
(defun AllBinaryRenderer.jset_instance (value) (setq AllBinaryRenderer.jcell_instance value))
(gv-define-simple-setter AllBinaryRenderer.jstatic_instance AllBinaryRenderer.jset_instance)

(defun AllBinaryRenderer.jnew_0 ()
  (let ((this (make-instance 'AllBinaryRenderer)))
    (AllBinaryRenderer.jinit_0 this)
    this))

(defun AllBinaryRenderer.jinit_0 (this)
  this)

    
(defun AllBinaryRenderer.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryRenderer.jstatic_instance)))))

    
(unless (fboundp 'jm_setRunnable_1) (cl-defgeneric jm_setRunnable_1 (this p1)))
(cl-defmethod jm_setRunnable_1 ((this AllBinaryRenderer) l_runnable)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_clearRunnable_0) (cl-defgeneric jm_clearRunnable_0 (this)))
(cl-defmethod jm_clearRunnable_0 ((this AllBinaryRenderer))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "AllBinaryRenderer" "org.allbinary.android.view")

