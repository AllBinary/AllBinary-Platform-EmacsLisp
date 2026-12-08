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
;;;; package org.allbinary.android.input.api1

(defclass VirtualKeyboardAPI1 (VirtualKeyboard)
  ())

(JR.registerInterfaces (quote VirtualKeyboardAPI1) (quote (VirtualKeyboardEventListenerInterface )))

(defvar VirtualKeyboardAPI1.jcell_MIN_API :jnone)
(defun VirtualKeyboardAPI1.jstatic_MIN_API ()
  (when (eq VirtualKeyboardAPI1.jcell_MIN_API :jnone) (setq VirtualKeyboardAPI1.jcell_MIN_API 0) (setq VirtualKeyboardAPI1.jcell_MIN_API 1))
  VirtualKeyboardAPI1.jcell_MIN_API)
(defun VirtualKeyboardAPI1.jset_MIN_API (value) (setq VirtualKeyboardAPI1.jcell_MIN_API value))
(gv-define-simple-setter VirtualKeyboardAPI1.jstatic_MIN_API VirtualKeyboardAPI1.jset_MIN_API)

(defvar VirtualKeyboardAPI1.jcell_MAX_API :jnone)
(defun VirtualKeyboardAPI1.jstatic_MAX_API ()
  (when (eq VirtualKeyboardAPI1.jcell_MAX_API :jnone) (setq VirtualKeyboardAPI1.jcell_MAX_API 0) (setq VirtualKeyboardAPI1.jcell_MAX_API 2))
  VirtualKeyboardAPI1.jcell_MAX_API)
(defun VirtualKeyboardAPI1.jset_MAX_API (value) (setq VirtualKeyboardAPI1.jcell_MAX_API value))
(gv-define-simple-setter VirtualKeyboardAPI1.jstatic_MAX_API VirtualKeyboardAPI1.jset_MAX_API)

    
(defun VirtualKeyboardAPI1.jnew_1 (l_activity)
  (let ((this (make-instance 'VirtualKeyboardAPI1)))
    (VirtualKeyboardAPI1.jinit_1 this l_activity)
    this))

(defun VirtualKeyboardAPI1.jinit_1 (this l_activity)
  (JR.superInit "VirtualKeyboard" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_onVirtualKeyboardEvent_1) (cl-defgeneric jm_onVirtualKeyboardEvent_1 (this p1)))
(cl-defmethod jm_onVirtualKeyboardEvent_1 ((this VirtualKeyboardAPI1) l_virtualKeyboardEvent)
  (if (or (and l_virtualKeyboardEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'VirtualKeyboardEvent) (not (JR.instanceOf l_virtualKeyboardEvent 'VirtualKeyboardEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote VirtualKeyboard) (function jm_onVirtualKeyboardEvent_1) this l_virtualKeyboardEvent)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this VirtualKeyboardAPI1) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote VirtualKeyboard) (function jm_onEvent_1) this l_eventObject)))))
(JR.inheritStatics "VirtualKeyboardAPI1" "VirtualKeyboard")
(JR.inheritStatics "VirtualKeyboardAPI1" "VirtualKeyboardEventListenerInterface")


(JR.classPackage "VirtualKeyboardAPI1" "org.allbinary.android.input.api1")

