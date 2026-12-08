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
;;;; package org.allbinary.android.api19

(defclass ActivityFractureUtilAPI19 (ActivityFractureUtilAPI5)
  ())

(defvar ActivityFractureUtilAPI19.jcell_instance19 :jnone)
(defun ActivityFractureUtilAPI19.jstatic_instance19 ()
  (when (eq ActivityFractureUtilAPI19.jcell_instance19 :jnone) (setq ActivityFractureUtilAPI19.jcell_instance19 nil) (setq ActivityFractureUtilAPI19.jcell_instance19 (ActivityFractureUtilAPI19.jnew_0)))
  ActivityFractureUtilAPI19.jcell_instance19)
(defun ActivityFractureUtilAPI19.jset_instance19 (value) (setq ActivityFractureUtilAPI19.jcell_instance19 value))
(gv-define-simple-setter ActivityFractureUtilAPI19.jstatic_instance19 ActivityFractureUtilAPI19.jset_instance19)

(defun ActivityFractureUtilAPI19.jnew_0 ()
  (let ((this (make-instance 'ActivityFractureUtilAPI19)))
    (ActivityFractureUtilAPI19.jinit_0 this)
    this))

(defun ActivityFractureUtilAPI19.jinit_0 (this)
  (JR.superInit "ActivityFractureUtilAPI5" 0 this)
  this)

    
(defun ActivityFractureUtilAPI19.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ActivityFractureUtilAPI19.jstatic_instance19)))))

    
(unless (fboundp 'jm_setFullScreen_1) (cl-defgeneric jm_setFullScreen_1 (this p1)))
(cl-defmethod jm_setFullScreen_1 ((this ActivityFractureUtilAPI19) l_activity)
  (let (l_decorView l_visibility)
    (cl-block jreturn
        (setf l_decorView (jm_getDecorView_0 (jm_getWindow_0 l_activity)))
        (setf l_visibility (logior (logior (View.jstatic_SYSTEM_UI_FLAG_IMMERSIVE_STICKY) (View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION)) (View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN)))
        (jm_setSystemUiVisibility_1 l_decorView l_visibility))))
(JR.inheritStatics "ActivityFractureUtilAPI19" "ActivityFractureUtilAPI5")


(JR.classPackage "ActivityFractureUtilAPI19" "org.allbinary.android.api19")

