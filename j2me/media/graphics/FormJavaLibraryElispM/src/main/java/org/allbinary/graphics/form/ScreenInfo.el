;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form

(defclass ScreenInfo (JObject)
  ((f_SMALL_WIDTH :initform 0)
   (f_SMALL_HEIGHT :initform 0)
   (f_MEDIUM_WIDTH :initform 0)
   (f_MEDIUM_HEIGHT :initform 0)))

(defvar ScreenInfo.jcell_instance :jnone)
(defun ScreenInfo.jstatic_instance ()
  (when (eq ScreenInfo.jcell_instance :jnone) (setq ScreenInfo.jcell_instance nil) (setq ScreenInfo.jcell_instance (ScreenInfo.jnew_0)))
  ScreenInfo.jcell_instance)
(defun ScreenInfo.jset_instance (value) (setq ScreenInfo.jcell_instance value))
(gv-define-simple-setter ScreenInfo.jstatic_instance ScreenInfo.jset_instance)

(defun ScreenInfo.jnew_0 ()
  (let ((this (make-instance 'ScreenInfo)))
    (ScreenInfo.jinit_0 this)
    this))

(defun ScreenInfo.jinit_0 (this)
    (setf (slot-value this 'f_SMALL_WIDTH) 320)
    (setf (slot-value this 'f_SMALL_HEIGHT) 240)
    (setf (slot-value this 'f_MEDIUM_WIDTH) 800)
    (setf (slot-value this 'f_MEDIUM_HEIGHT) 600)
  this)

    
(defun ScreenInfo.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScreenInfo.jstatic_instance)))))


(JR.classPackage "ScreenInfo" "org.allbinary.graphics.form")

