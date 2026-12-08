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
;;;; package org.allbinary.android.input.api3

(defclass VirtualKeyboardAPI3 (VirtualKeyboard)
  ((f_virtualKeyboard :initform nil)
   (f_activity :initform nil)
   (f_showVirtualKeyboardRunnable :initform nil)
   (f_hideVirtualKeyboardRunnable :initform nil)))

(JR.registerInterfaces (quote VirtualKeyboardAPI3) (quote (VirtualKeyboardEventListenerInterface )))

(defvar VirtualKeyboardAPI3.jcell_MAX_API :jnone)
(defun VirtualKeyboardAPI3.jstatic_MAX_API ()
  (when (eq VirtualKeyboardAPI3.jcell_MAX_API :jnone) (setq VirtualKeyboardAPI3.jcell_MAX_API 0) (setq VirtualKeyboardAPI3.jcell_MAX_API (Integer.jstatic_MAX_VALUE)))
  VirtualKeyboardAPI3.jcell_MAX_API)
(defun VirtualKeyboardAPI3.jset_MAX_API (value) (setq VirtualKeyboardAPI3.jcell_MAX_API value))
(gv-define-simple-setter VirtualKeyboardAPI3.jstatic_MAX_API VirtualKeyboardAPI3.jset_MAX_API)

(defvar VirtualKeyboardAPI3.jcell_MIN_API :jnone)
(defun VirtualKeyboardAPI3.jstatic_MIN_API ()
  (when (eq VirtualKeyboardAPI3.jcell_MIN_API :jnone) (setq VirtualKeyboardAPI3.jcell_MIN_API 0) (setq VirtualKeyboardAPI3.jcell_MIN_API 3))
  VirtualKeyboardAPI3.jcell_MIN_API)
(defun VirtualKeyboardAPI3.jset_MIN_API (value) (setq VirtualKeyboardAPI3.jcell_MIN_API value))
(gv-define-simple-setter VirtualKeyboardAPI3.jstatic_MIN_API VirtualKeyboardAPI3.jset_MIN_API)

    
(defun VirtualKeyboardAPI3.jnew_1 (l_activity)
  (let ((this (make-instance 'VirtualKeyboardAPI3)))
    (VirtualKeyboardAPI3.jinit_1 this l_activity)
    this))

(defun VirtualKeyboardAPI3.jinit_1 (this l_activity)
  (let (l_virtualKeyboardEventHandler)
    (cl-block jreturn
        (progn (JR.superInit "VirtualKeyboard" 0 this)
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_activity) l_activity)
        (setf (JR.lexicalField this 'f_showVirtualKeyboardRunnable) (ShowVirtualKeyboardRunnable.jnew_1 (JR.lexicalField this 'f_activity)))
        (setf (JR.lexicalField this 'f_hideVirtualKeyboardRunnable) (HideVirtualKeyboardRunnable.jnew_1 (JR.lexicalField this 'f_activity)))
        (setf l_virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
        (jm_removeAllListeners_0 l_virtualKeyboardEventHandler)
        (jm_addListenerInterface_1 l_virtualKeyboardEventHandler this)))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this VirtualKeyboardAPI3) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this)))))

    
(unless (fboundp 'jm_onVirtualKeyboardEvent_1) (cl-defgeneric jm_onVirtualKeyboardEvent_1 (this p1)))
(cl-defmethod jm_onVirtualKeyboardEvent_1 ((this VirtualKeyboardAPI3) l_virtualKeyboardEvent)
  (if (or (and l_virtualKeyboardEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'VirtualKeyboardEvent) (not (JR.instanceOf l_virtualKeyboardEvent 'VirtualKeyboardEvent)))) (cl-call-next-method)
  (let (l_isShow)
    (cl-block jreturn
        (setf l_isShow (jm_getSource_0 l_virtualKeyboardEvent))
        (if (jm_booleanValue_0 l_isShow)
            (progn
            (jm_showVirtualKeyboard_0 this))
            (progn
            (jm_hideVirtualKeyboard_0 this)))))))

    
(unless (fboundp 'jm_forceHide_0) (cl-defgeneric jm_forceHide_0 (this)))
(cl-defmethod jm_forceHide_0 ((this VirtualKeyboardAPI3))
  (let ()
    (cl-block jreturn
        (jm_hideVirtualKeyboard_0 this))))

    
(unless (fboundp 'jm_hide_0) (cl-defgeneric jm_hide_0 (this)))
(cl-defmethod jm_hide_0 ((this VirtualKeyboardAPI3))
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_virtualKeyboard)
            (progn
            (jm_forceHide_0 this))))))

    
(unless (fboundp 'jm_showVirtualKeyboard_0) (cl-defgeneric jm_showVirtualKeyboard_0 (this)))
(cl-defmethod jm_showVirtualKeyboard_0 ((this VirtualKeyboardAPI3))
  (let ()
    (cl-block jreturn
        (jm_runOnUiThread_1 (JR.lexicalField this 'f_activity) (JR.lexicalField this 'f_showVirtualKeyboardRunnable))
        (setf (JR.lexicalField this 'f_virtualKeyboard) t))))

    
(unless (fboundp 'jm_hideVirtualKeyboard_0) (cl-defgeneric jm_hideVirtualKeyboard_0 (this)))
(cl-defmethod jm_hideVirtualKeyboard_0 ((this VirtualKeyboardAPI3))
  (let ()
    (cl-block jreturn
        (jm_runOnUiThread_1 (JR.lexicalField this 'f_activity) (JR.lexicalField this 'f_hideVirtualKeyboardRunnable))
        (setf (JR.lexicalField this 'f_virtualKeyboard) nil))))
(JR.inheritStatics "VirtualKeyboardAPI3" "VirtualKeyboard")
(JR.inheritStatics "VirtualKeyboardAPI3" "VirtualKeyboardEventListenerInterface")


(JR.classPackage "VirtualKeyboardAPI3" "org.allbinary.android.input.api3")

