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
;;;; package org.allbinary.android.view

(defclass BaseViewWrapper (JObject)
  ())

(defvar BaseViewWrapper.jcell_NULL_VIEW_WRAPPER :jnone)
(defun BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER ()
  (when (eq BaseViewWrapper.jcell_NULL_VIEW_WRAPPER :jnone) (setq BaseViewWrapper.jcell_NULL_VIEW_WRAPPER nil) (setq BaseViewWrapper.jcell_NULL_VIEW_WRAPPER (BaseViewWrapper.jnew_0)))
  BaseViewWrapper.jcell_NULL_VIEW_WRAPPER)
(defun BaseViewWrapper.jset_NULL_VIEW_WRAPPER (value) (setq BaseViewWrapper.jcell_NULL_VIEW_WRAPPER value))
(gv-define-simple-setter BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER BaseViewWrapper.jset_NULL_VIEW_WRAPPER)

(defun BaseViewWrapper.jnew_0 ()
  (let ((this (make-instance 'BaseViewWrapper)))
    (BaseViewWrapper.jinit_0 this)
    this))

(defun BaseViewWrapper.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_invalidate_0) (cl-defgeneric jm_invalidate_0 (this)))
(cl-defmethod jm_invalidate_0 ((this BaseViewWrapper))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_postInvalidate_0) (cl-defgeneric jm_postInvalidate_0 (this)))
(cl-defmethod jm_postInvalidate_0 ((this BaseViewWrapper))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "BaseViewWrapper" "org.allbinary.android.view")

