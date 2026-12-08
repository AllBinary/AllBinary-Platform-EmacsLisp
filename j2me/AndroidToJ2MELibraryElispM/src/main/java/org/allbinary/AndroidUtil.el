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
;;;; package org.allbinary

(defclass AndroidUtil (JObject)
  ())

(defvar AndroidUtil.jcell_NULL_ACTIVITY :jnone)
(defun AndroidUtil.jstatic_NULL_ACTIVITY ()
  (when (eq AndroidUtil.jcell_NULL_ACTIVITY :jnone) (setq AndroidUtil.jcell_NULL_ACTIVITY nil) (setq AndroidUtil.jcell_NULL_ACTIVITY (Activity.jnew_0)))
  AndroidUtil.jcell_NULL_ACTIVITY)
(defun AndroidUtil.jset_NULL_ACTIVITY (value) (setq AndroidUtil.jcell_NULL_ACTIVITY value))
(gv-define-simple-setter AndroidUtil.jstatic_NULL_ACTIVITY AndroidUtil.jset_NULL_ACTIVITY)

(defvar AndroidUtil.jcell_version :jnone)
(defun AndroidUtil.jstatic_version ()
  (when (eq AndroidUtil.jcell_version :jnone) (setq AndroidUtil.jcell_version 0) (setq AndroidUtil.jcell_version (Integer.jm_parseInt_1 (slot-value (Build.jstatic_VERSION) 'f_SDK))))
  AndroidUtil.jcell_version)
(defun AndroidUtil.jset_version (value) (setq AndroidUtil.jcell_version value))
(gv-define-simple-setter AndroidUtil.jstatic_version AndroidUtil.jset_version)

(defun AndroidUtil.jnew_0 ()
  (let ((this (make-instance 'AndroidUtil)))
    (AndroidUtil.jinit_0 this)
    this))

(defun AndroidUtil.jinit_0 (this)
  this)

    
(defun AndroidUtil.jm_isMemoryRestrictive_0 ()
  (let ()
    (cl-block jreturn
        (if (< (AndroidUtil.jstatic_version) 30)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(defun AndroidUtil.jm_isAndroid_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "AndroidUtil" "org.allbinary")

