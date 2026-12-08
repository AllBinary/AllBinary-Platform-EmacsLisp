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
;;;; package org.allbinary.string

(defclass CommonStateStrings (JObject)
  ((f_CONTEXT :initform nil)
   (f_FINISH :initform nil)
   (f_CREATE :initform nil)
   (f_START :initform nil)
   (f_RESTART :initform nil)
   (f_RESUME :initform nil)
   (f_PAUSE :initform nil)
   (f_STOP :initform nil)
   (f_DESTROY :initform nil)
   (f_BIND :initform nil)
   (f_ON_SAVE_INSTANCE_STATE :initform nil)
   (f_ON_START_COMMAND :initform nil)))

(defvar CommonStateStrings.jcell_instance :jnone)
(defun CommonStateStrings.jstatic_instance ()
  (when (eq CommonStateStrings.jcell_instance :jnone) (setq CommonStateStrings.jcell_instance nil) (setq CommonStateStrings.jcell_instance (CommonStateStrings.jnew_0)))
  CommonStateStrings.jcell_instance)
(defun CommonStateStrings.jset_instance (value) (setq CommonStateStrings.jcell_instance value))
(gv-define-simple-setter CommonStateStrings.jstatic_instance CommonStateStrings.jset_instance)

(defun CommonStateStrings.jnew_0 ()
  (let ((this (make-instance 'CommonStateStrings)))
    (CommonStateStrings.jinit_0 this)
    this))

(defun CommonStateStrings.jinit_0 (this)
    (setf (slot-value this 'f_CONTEXT) "Context: ")
    (setf (slot-value this 'f_FINISH) "finish")
    (setf (slot-value this 'f_CREATE) "onCreate")
    (setf (slot-value this 'f_START) "onStart")
    (setf (slot-value this 'f_RESTART) "onRestart")
    (setf (slot-value this 'f_RESUME) "onResume")
    (setf (slot-value this 'f_PAUSE) "onPause")
    (setf (slot-value this 'f_STOP) "onStop")
    (setf (slot-value this 'f_DESTROY) "onDestroy")
    (setf (slot-value this 'f_BIND) "onBind")
    (setf (slot-value this 'f_ON_SAVE_INSTANCE_STATE) "onSaveInstanceState")
    (setf (slot-value this 'f_ON_START_COMMAND) "onStartCommand")
  this)

    
(defun CommonStateStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CommonStateStrings.jstatic_instance)))))


(JR.classPackage "CommonStateStrings" "org.allbinary.string")

