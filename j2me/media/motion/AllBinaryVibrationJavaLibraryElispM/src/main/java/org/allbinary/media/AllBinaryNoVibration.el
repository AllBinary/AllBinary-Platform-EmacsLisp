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
;;;; package org.allbinary.media

(defclass AllBinaryNoVibration (AllBinaryVibrationME)
  ())

(defvar AllBinaryNoVibration.jcell_NO_VIBRATION :jnone)
(defun AllBinaryNoVibration.jstatic_NO_VIBRATION ()
  (when (eq AllBinaryNoVibration.jcell_NO_VIBRATION :jnone) (setq AllBinaryNoVibration.jcell_NO_VIBRATION nil) (setq AllBinaryNoVibration.jcell_NO_VIBRATION (AllBinaryNoVibration.jnew_0)))
  AllBinaryNoVibration.jcell_NO_VIBRATION)
(defun AllBinaryNoVibration.jset_NO_VIBRATION (value) (setq AllBinaryNoVibration.jcell_NO_VIBRATION value))
(gv-define-simple-setter AllBinaryNoVibration.jstatic_NO_VIBRATION AllBinaryNoVibration.jset_NO_VIBRATION)

(defun AllBinaryNoVibration.jnew_0 ()
  (let ((this (make-instance 'AllBinaryNoVibration)))
    (AllBinaryNoVibration.jinit_0 this)
    this))

(defun AllBinaryNoVibration.jinit_0 (this)
  (JR.superInit "AllBinaryVibrationME" 0 this)
  this)

    
(unless (fboundp 'jm_vibrate_3) (cl-defgeneric jm_vibrate_3 (this p1 p2 p3)))
(cl-defmethod jm_vibrate_3 ((this AllBinaryNoVibration) l_duration l_type l_volume)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AllBinaryNoVibration" "AllBinaryVibrationME")


(JR.classPackage "AllBinaryNoVibration" "org.allbinary.media")

