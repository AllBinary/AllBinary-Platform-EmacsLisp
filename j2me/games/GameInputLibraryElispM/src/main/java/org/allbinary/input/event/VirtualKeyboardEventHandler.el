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
;;;; package org.allbinary.input.event

(defclass VirtualKeyboardEventHandler (BasicEventHandler)
  ((f_SHOW_EVENT :initform nil)
   (f_HIDE_EVENT :initform nil)))

(defvar VirtualKeyboardEventHandler.jcell_gameKeyEventHandler :jnone)
(defun VirtualKeyboardEventHandler.jstatic_gameKeyEventHandler ()
  (when (eq VirtualKeyboardEventHandler.jcell_gameKeyEventHandler :jnone) (setq VirtualKeyboardEventHandler.jcell_gameKeyEventHandler nil) (setq VirtualKeyboardEventHandler.jcell_gameKeyEventHandler (VirtualKeyboardEventHandler.jnew_0)))
  VirtualKeyboardEventHandler.jcell_gameKeyEventHandler)
(defun VirtualKeyboardEventHandler.jset_gameKeyEventHandler (value) (setq VirtualKeyboardEventHandler.jcell_gameKeyEventHandler value))
(gv-define-simple-setter VirtualKeyboardEventHandler.jstatic_gameKeyEventHandler VirtualKeyboardEventHandler.jset_gameKeyEventHandler)

    
(defun VirtualKeyboardEventHandler.jnew_0 ()
  (let ((this (make-instance 'VirtualKeyboardEventHandler)))
    (VirtualKeyboardEventHandler.jinit_0 this)
    this))

(defun VirtualKeyboardEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_SHOW_EVENT) (VirtualKeyboardEvent.jnew_1 (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE)))
    (setf (slot-value this 'f_HIDE_EVENT) (VirtualKeyboardEvent.jnew_1 (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun VirtualKeyboardEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VirtualKeyboardEventHandler.jstatic_gameKeyEventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this VirtualKeyboardEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_virtualKeyboardEventListenerInterface)
    (cl-block jreturn
        (setf l_virtualKeyboardEventListenerInterface l_eventListenerInterface)
        (jm_onVirtualKeyboardEvent_1 l_virtualKeyboardEventListenerInterface l_eventObject)))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this VirtualKeyboardEventHandler))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (Thread.jm_sleep_1 120)
            (jm_fireEvent_1 this (JR.lexicalField this 'f_SHOW_EVENT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "open" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this VirtualKeyboardEventHandler))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (Thread.jm_sleep_1 120)
            (jm_fireEvent_1 this (JR.lexicalField this 'f_HIDE_EVENT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "VirtualKeyboardEventHandler" "BasicEventHandler")


(JR.classPackage "VirtualKeyboardEventHandler" "org.allbinary.input.event")

