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
;;;; package org.allbinary.android.api30

(defclass ActivityFractureUtilAPI30 (ActivityFractureUtilAPI5)
  ())

(defvar ActivityFractureUtilAPI30.jcell_instance30 :jnone)
(defun ActivityFractureUtilAPI30.jstatic_instance30 ()
  (when (eq ActivityFractureUtilAPI30.jcell_instance30 :jnone) (setq ActivityFractureUtilAPI30.jcell_instance30 nil) (setq ActivityFractureUtilAPI30.jcell_instance30 (ActivityFractureUtilAPI30.jnew_0)))
  ActivityFractureUtilAPI30.jcell_instance30)
(defun ActivityFractureUtilAPI30.jset_instance30 (value) (setq ActivityFractureUtilAPI30.jcell_instance30 value))
(gv-define-simple-setter ActivityFractureUtilAPI30.jstatic_instance30 ActivityFractureUtilAPI30.jset_instance30)

(defun ActivityFractureUtilAPI30.jnew_0 ()
  (let ((this (make-instance 'ActivityFractureUtilAPI30)))
    (ActivityFractureUtilAPI30.jinit_0 this)
    this))

(defun ActivityFractureUtilAPI30.jinit_0 (this)
  (JR.superInit "ActivityFractureUtilAPI5" 0 this)
  this)

    
(defun ActivityFractureUtilAPI30.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ActivityFractureUtilAPI30.jstatic_instance30)))))

    
(unless (fboundp 'jm_setFullScreen_1) (cl-defgeneric jm_setFullScreen_1 (this p1)))
(cl-defmethod jm_setFullScreen_1 ((this ActivityFractureUtilAPI30) l_activity)
  (let (l_window l_windowInsetsController)
    (cl-block jreturn
        (setf l_window (jm_getWindow_0 l_activity))
        (setf l_windowInsetsController (WindowCompat.jm_getInsetsController_2 l_window (jm_getDecorView_0 l_window)))
        (jm_hide_1 l_windowInsetsController (jm_systemBars_0 (WindowInsetsCompat.jstatic_Type)))
        (jm_setSystemBarsBehavior_1 l_windowInsetsController (WindowInsetsControllerCompat.jstatic_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)))))
(JR.inheritStatics "ActivityFractureUtilAPI30" "ActivityFractureUtilAPI5")


(JR.classPackage "ActivityFractureUtilAPI30" "org.allbinary.android.api30")

