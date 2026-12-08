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
;;;; package org.allbinary.android.api1

(defclass ActivityFractureUtilAPI1 (ActivityFractureUtil)
  ())

(defvar ActivityFractureUtilAPI1.jcell_instance :jnone)
(defun ActivityFractureUtilAPI1.jstatic_instance ()
  (when (eq ActivityFractureUtilAPI1.jcell_instance :jnone) (setq ActivityFractureUtilAPI1.jcell_instance nil) (setq ActivityFractureUtilAPI1.jcell_instance (ActivityFractureUtilAPI1.jnew_0)))
  ActivityFractureUtilAPI1.jcell_instance)
(defun ActivityFractureUtilAPI1.jset_instance (value) (setq ActivityFractureUtilAPI1.jcell_instance value))
(gv-define-simple-setter ActivityFractureUtilAPI1.jstatic_instance ActivityFractureUtilAPI1.jset_instance)

(defun ActivityFractureUtilAPI1.jnew_0 ()
  (let ((this (make-instance 'ActivityFractureUtilAPI1)))
    (ActivityFractureUtilAPI1.jinit_0 this)
    this))

(defun ActivityFractureUtilAPI1.jinit_0 (this)
  (JR.superInit "ActivityFractureUtil" 0 this)
  this)

    
(defun ActivityFractureUtilAPI1.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ActivityFractureUtilAPI1.jstatic_instance)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this ActivityFractureUtilAPI1) l_activity)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setFullScreen_1) (cl-defgeneric jm_setFullScreen_1 (this p1)))
(cl-defmethod jm_setFullScreen_1 ((this ActivityFractureUtilAPI1) l_activity)
  (let ()
    (cl-block jreturn
        (jm_setFlags_2 (jm_getWindow_0 l_activity) (slot-value (WindowManager.jstatic_LayoutParams) 'f_FLAG_FULLSCREEN) (slot-value (WindowManager.jstatic_LayoutParams) 'f_FLAG_FULLSCREEN)))))
(JR.inheritStatics "ActivityFractureUtilAPI1" "ActivityFractureUtil")


(JR.classPackage "ActivityFractureUtilAPI1" "org.allbinary.android.api1")

