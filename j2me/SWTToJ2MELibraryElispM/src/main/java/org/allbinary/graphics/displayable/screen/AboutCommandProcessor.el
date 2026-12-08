;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2022 AllBinary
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
;;;; package org.allbinary.graphics.displayable.screen

(defclass AboutCommandProcessor (JObject)
  ())

(defvar AboutCommandProcessor.jcell_instance :jnone)
(defun AboutCommandProcessor.jstatic_instance ()
  (when (eq AboutCommandProcessor.jcell_instance :jnone) (setq AboutCommandProcessor.jcell_instance nil) (setq AboutCommandProcessor.jcell_instance (AboutCommandProcessor.jnew_0)))
  AboutCommandProcessor.jcell_instance)
(defun AboutCommandProcessor.jset_instance (value) (setq AboutCommandProcessor.jcell_instance value))
(gv-define-simple-setter AboutCommandProcessor.jstatic_instance AboutCommandProcessor.jset_instance)

(defun AboutCommandProcessor.jnew_0 ()
  (let ((this (make-instance 'AboutCommandProcessor)))
    (AboutCommandProcessor.jinit_0 this)
    this))

(defun AboutCommandProcessor.jinit_0 (this)
  this)

    
(defun AboutCommandProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AboutCommandProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this AboutCommandProcessor) l_midletCommandListener l_command l_canvas)
  (let ()
    (cl-block jreturn
        (jm_commandAction_2 l_midletCommandListener l_command l_canvas))))


(JR.classPackage "AboutCommandProcessor" "org.allbinary.graphics.displayable.screen")

