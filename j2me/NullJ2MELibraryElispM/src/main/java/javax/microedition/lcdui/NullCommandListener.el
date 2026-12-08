;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package javax.microedition.lcdui

(defclass NullCommandListener (JObject)
  ())

(JR.registerInterfaces (quote NullCommandListener) (quote (CommandListener )))

(defvar NullCommandListener.jcell_NULL_COMMAND_LISTENER :jnone)
(defun NullCommandListener.jstatic_NULL_COMMAND_LISTENER ()
  (when (eq NullCommandListener.jcell_NULL_COMMAND_LISTENER :jnone) (setq NullCommandListener.jcell_NULL_COMMAND_LISTENER nil) (setq NullCommandListener.jcell_NULL_COMMAND_LISTENER (NullCommandListener.jnew_0)))
  NullCommandListener.jcell_NULL_COMMAND_LISTENER)
(defun NullCommandListener.jset_NULL_COMMAND_LISTENER (value) (setq NullCommandListener.jcell_NULL_COMMAND_LISTENER value))
(gv-define-simple-setter NullCommandListener.jstatic_NULL_COMMAND_LISTENER NullCommandListener.jset_NULL_COMMAND_LISTENER)

(defun NullCommandListener.jnew_0 ()
  (let ((this (make-instance 'NullCommandListener)))
    (NullCommandListener.jinit_0 this)
    this))

(defun NullCommandListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_commandAction_2) (cl-defgeneric jm_commandAction_2 (this p1 p2)))
(cl-defmethod jm_commandAction_2 ((this NullCommandListener) l_c l_d)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullCommandListener" "CommandListener")


(JR.classPackage "NullCommandListener" "javax.microedition.lcdui")

