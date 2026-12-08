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
;;;; package org.allbinary.input.automation

(defclass PointHelper (JObject)
  ())

(defvar PointHelper.jcell_two :jnone)
(defun PointHelper.jstatic_two ()
  (when (eq PointHelper.jcell_two :jnone) (setq PointHelper.jcell_two 0.0) (setq PointHelper.jcell_two 2.0))
  PointHelper.jcell_two)
(defun PointHelper.jset_two (value) (setq PointHelper.jcell_two value))
(gv-define-simple-setter PointHelper.jstatic_two PointHelper.jset_two)

    
(defun PointHelper.jnew_0 ()
  (let ((this (make-instance 'PointHelper)))
    (PointHelper.jinit_0 this)
    this))

(defun PointHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PointHelper.jm_getCenterPoint_1 (l_rectangle)
  (let (l_x l_y)
    (cl-block jreturn
        (setf l_x (+ (float (jm_getX_0 l_rectangle)) (/ (float (jm_getWidth_0 l_rectangle)) (PointHelper.jstatic_two))))
        (setf l_y (+ (float (jm_getY_0 l_rectangle)) (/ (float (jm_getHeight_0 l_rectangle)) (PointHelper.jstatic_two))))
        (cl-return-from jreturn (PointFactory.jm_getInstance_2 (JR.i32 l_x) (JR.i32 l_y))))))


(JR.classPackage "PointHelper" "org.allbinary.input.automation")

