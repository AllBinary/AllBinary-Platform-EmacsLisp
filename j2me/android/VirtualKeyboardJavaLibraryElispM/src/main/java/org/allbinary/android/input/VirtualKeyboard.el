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
;;;; package org.allbinary.android.input

(defclass VirtualKeyboard (JObject)
  ())

(defvar VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD :jnone)
(defun VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD ()
  (when (eq VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD :jnone) (setq VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD nil) (setq VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD (VirtualKeyboard.jnew_0)))
  VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD)
(defun VirtualKeyboard.jset_NULL_VIRTUAL_KEYBOARD (value) (setq VirtualKeyboard.jcell_NULL_VIRTUAL_KEYBOARD value))
(gv-define-simple-setter VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD VirtualKeyboard.jset_NULL_VIRTUAL_KEYBOARD)

(defun VirtualKeyboard.jnew_0 ()
  (let ((this (make-instance 'VirtualKeyboard)))
    (VirtualKeyboard.jinit_0 this)
    this))

(defun VirtualKeyboard.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this VirtualKeyboard) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onVirtualKeyboardEvent_1) (cl-defgeneric jm_onVirtualKeyboardEvent_1 (this p1)))
(cl-defmethod jm_onVirtualKeyboardEvent_1 ((this VirtualKeyboard) l_virtualKeyboardEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_forceHide_0) (cl-defgeneric jm_forceHide_0 (this)))
(cl-defmethod jm_forceHide_0 ((this VirtualKeyboard))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_hide_0) (cl-defgeneric jm_hide_0 (this)))
(cl-defmethod jm_hide_0 ((this VirtualKeyboard))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "VirtualKeyboard" "org.allbinary.android.input")

