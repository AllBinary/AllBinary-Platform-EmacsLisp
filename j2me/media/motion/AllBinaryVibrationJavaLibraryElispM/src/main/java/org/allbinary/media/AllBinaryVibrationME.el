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

(defclass AllBinaryVibrationME (JObject)
  ())

(defun AllBinaryVibrationME.jnew_0 ()
  (let ((this (make-instance 'AllBinaryVibrationME)))
    (AllBinaryVibrationME.jinit_0 this)
    this))

(defun AllBinaryVibrationME.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_vibrate_3) (cl-defgeneric jm_vibrate_3 (this p1 p2 p3)))
(cl-defmethod jm_vibrate_3 ((this AllBinaryVibrationME) l_duration l_type l_volume)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "AllBinaryVibrationME" "org.allbinary.media")

