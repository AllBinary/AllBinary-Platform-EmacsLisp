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

(defclass AllBinaryVibration (AllBinaryVibrationME)
  ((f_vibrator :initform nil)))

(defvar AllBinaryVibration.jcell_VIBRATION :jnone)
(defun AllBinaryVibration.jstatic_VIBRATION ()
  (when (eq AllBinaryVibration.jcell_VIBRATION :jnone) (setq AllBinaryVibration.jcell_VIBRATION nil) (setq AllBinaryVibration.jcell_VIBRATION (AllBinaryNoVibration.jstatic_NO_VIBRATION)))
  AllBinaryVibration.jcell_VIBRATION)
(defun AllBinaryVibration.jset_VIBRATION (value) (setq AllBinaryVibration.jcell_VIBRATION value))
(gv-define-simple-setter AllBinaryVibration.jstatic_VIBRATION AllBinaryVibration.jset_VIBRATION)

    
(defun AllBinaryVibration.jnew_0 ()
  (let ((this (make-instance 'AllBinaryVibration)))
    (AllBinaryVibration.jinit_0 this)
    this))

(defun AllBinaryVibration.jinit_0 (this)
  (JR.superInit "AllBinaryVibrationME" 0 this)
    (setf (slot-value this 'f_vibrator) (jm_getSystemService_1 (jm_getContext_0 (ResourceUtil.jm_getInstance_0)) (Context.jstatic_VIBRATOR_SERVICE)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AllBinaryVibration.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryVibration.jstatic_VIBRATION)))))

    
(defun AllBinaryVibration.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (if (= (jm_intValue_0 (jm_getValue_0 (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_VIBRATION))) 0)
            (progn
            (setf (AllBinaryVibration.jstatic_VIBRATION) (AllBinaryNoVibration.jstatic_NO_VIBRATION)))
            (progn
            (setf (AllBinaryVibration.jstatic_VIBRATION) (AllBinaryVibration.jnew_0)))))))

    
(unless (fboundp 'jm_vibrate_3) (cl-defgeneric jm_vibrate_3 (this p1 p2 p3)))
(cl-defmethod jm_vibrate_3 ((this AllBinaryVibration) l_duration l_type l_volume)
  (let ()
    (cl-block jreturn
        (jm_vibrate_1 (JR.lexicalField this 'f_vibrator) (JR.i64 l_duration)))))
(JR.inheritStatics "AllBinaryVibration" "AllBinaryVibrationME")


(JR.classPackage "AllBinaryVibration" "org.allbinary.media")

