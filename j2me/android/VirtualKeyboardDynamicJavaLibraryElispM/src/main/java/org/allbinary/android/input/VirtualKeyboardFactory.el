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

(defclass VirtualKeyboardFactory (JObject)
  ())

(defvar VirtualKeyboardFactory.jcell_virtualKeyboard :jnone)
(defun VirtualKeyboardFactory.jstatic_virtualKeyboard ()
  (when (eq VirtualKeyboardFactory.jcell_virtualKeyboard :jnone) (setq VirtualKeyboardFactory.jcell_virtualKeyboard nil) (setq VirtualKeyboardFactory.jcell_virtualKeyboard (VirtualKeyboard.jstatic_NULL_VIRTUAL_KEYBOARD)))
  VirtualKeyboardFactory.jcell_virtualKeyboard)
(defun VirtualKeyboardFactory.jset_virtualKeyboard (value) (setq VirtualKeyboardFactory.jcell_virtualKeyboard value))
(gv-define-simple-setter VirtualKeyboardFactory.jstatic_virtualKeyboard VirtualKeyboardFactory.jset_virtualKeyboard)

(defun VirtualKeyboardFactory.jnew_0 ()
  (let ((this (make-instance 'VirtualKeyboardFactory)))
    (VirtualKeyboardFactory.jinit_0 this)
    this))

(defun VirtualKeyboardFactory.jinit_0 (this)
  this)

    
(defun VirtualKeyboardFactory.jm_init_1 (l_activity)
  (let (l_SDK_VERSION)
    (cl-block jreturn
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (if (<= l_SDK_VERSION 2)
            (progn
            (setf (VirtualKeyboardFactory.jstatic_virtualKeyboard) (VirtualKeyboardAPI1.jnew_1 l_activity)))
            (progn
            (setf (VirtualKeyboardFactory.jstatic_virtualKeyboard) (VirtualKeyboardAPI3.jnew_1 l_activity)))))))

    
(defun VirtualKeyboardFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VirtualKeyboardFactory.jstatic_virtualKeyboard)))))


(JR.classPackage "VirtualKeyboardFactory" "org.allbinary.android.input")

