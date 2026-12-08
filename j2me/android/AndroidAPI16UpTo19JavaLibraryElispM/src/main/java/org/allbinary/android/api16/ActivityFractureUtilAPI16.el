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
;;;; package org.allbinary.android.api16

(defclass ActivityFractureUtilAPI16 (ActivityFractureUtilAPI5)
  ())

(defvar ActivityFractureUtilAPI16.jcell_instance16 :jnone)
(defun ActivityFractureUtilAPI16.jstatic_instance16 ()
  (when (eq ActivityFractureUtilAPI16.jcell_instance16 :jnone) (setq ActivityFractureUtilAPI16.jcell_instance16 nil) (setq ActivityFractureUtilAPI16.jcell_instance16 (ActivityFractureUtilAPI16.jnew_0)))
  ActivityFractureUtilAPI16.jcell_instance16)
(defun ActivityFractureUtilAPI16.jset_instance16 (value) (setq ActivityFractureUtilAPI16.jcell_instance16 value))
(gv-define-simple-setter ActivityFractureUtilAPI16.jstatic_instance16 ActivityFractureUtilAPI16.jset_instance16)

(defun ActivityFractureUtilAPI16.jnew_0 ()
  (let ((this (make-instance 'ActivityFractureUtilAPI16)))
    (ActivityFractureUtilAPI16.jinit_0 this)
    this))

(defun ActivityFractureUtilAPI16.jinit_0 (this)
  (JR.superInit "ActivityFractureUtilAPI5" 0 this)
  this)

    
(defun ActivityFractureUtilAPI16.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ActivityFractureUtilAPI16.jstatic_instance16)))))

    
(unless (fboundp 'jm_setFullScreen_1) (cl-defgeneric jm_setFullScreen_1 (this p1)))
(cl-defmethod jm_setFullScreen_1 ((this ActivityFractureUtilAPI16) l_activity)
  (let (l_decorView l_visibility)
    (cl-block jreturn
        (setf l_decorView (jm_getDecorView_0 (jm_getWindow_0 l_activity)))
        (setf l_visibility (logior (View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION) (View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN)))
        (jm_setSystemUiVisibility_1 l_decorView l_visibility))))
(JR.inheritStatics "ActivityFractureUtilAPI16" "ActivityFractureUtilAPI5")


(JR.classPackage "ActivityFractureUtilAPI16" "org.allbinary.android.api16")

