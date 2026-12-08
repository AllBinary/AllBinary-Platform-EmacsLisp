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
;;;; package org.allbinary.android.activity

(defclass NullProgressActivity (JObject)
  ())

(JR.registerInterfaces (quote NullProgressActivity) (quote (ProgressActivityInterface )))

(defvar NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY :jnone)
(defun NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY ()
  (when (eq NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY :jnone) (setq NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY nil) (setq NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY (NullProgressActivity.jnew_0)))
  NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY)
(defun NullProgressActivity.jset_NULL_PROGRESS_ACTIVITY (value) (setq NullProgressActivity.jcell_NULL_PROGRESS_ACTIVITY value))
(gv-define-simple-setter NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY NullProgressActivity.jset_NULL_PROGRESS_ACTIVITY)

(defun NullProgressActivity.jnew_0 ()
  (let ((this (make-instance 'NullProgressActivity)))
    (NullProgressActivity.jinit_0 this)
    this))

(defun NullProgressActivity.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_runOnUiThread_1) (cl-defgeneric jm_runOnUiThread_1 (this p1)))
(cl-defmethod jm_runOnUiThread_1 ((this NullProgressActivity) l_action)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onDismissTitleProgressBar_0) (cl-defgeneric jm_onDismissTitleProgressBar_0 (this)))
(cl-defmethod jm_onDismissTitleProgressBar_0 ((this NullProgressActivity))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onShowTitleProgressBar_2) (cl-defgeneric jm_onShowTitleProgressBar_2 (this p1 p2)))
(cl-defmethod jm_onShowTitleProgressBar_2 ((this NullProgressActivity) l_value l_indeterminate)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onTitleProgressBarSetProgress_1) (cl-defgeneric jm_onTitleProgressBarSetProgress_1 (this p1)))
(cl-defmethod jm_onTitleProgressBarSetProgress_1 ((this NullProgressActivity) l_value)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullProgressActivity" "ProgressActivityInterface")


(JR.classPackage "NullProgressActivity" "org.allbinary.android.activity")

