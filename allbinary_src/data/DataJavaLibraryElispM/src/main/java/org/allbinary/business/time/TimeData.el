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
;;;; package org.allbinary.business.time

(defclass TimeData (JObject)
  ((f_NAME :initform nil)
   (f_START :initform nil)
   (f_END :initform nil)))

(defvar TimeData.jcell_instance :jnone)
(defun TimeData.jstatic_instance ()
  (when (eq TimeData.jcell_instance :jnone) (setq TimeData.jcell_instance nil) (setq TimeData.jcell_instance (TimeData.jnew_0)))
  TimeData.jcell_instance)
(defun TimeData.jset_instance (value) (setq TimeData.jcell_instance value))
(gv-define-simple-setter TimeData.jstatic_instance TimeData.jset_instance)

    
(defun TimeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TimeData.jstatic_instance)))))

    
(defun TimeData.jnew_0 ()
  (let ((this (make-instance 'TimeData)))
    (TimeData.jinit_0 this)
    this))

(defun TimeData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "TIME_NAME")
    (setf (slot-value this 'f_START) "TIME_START")
    (setf (slot-value this 'f_END) "TIME_END")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TimeData" "org.allbinary.business.time")

