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
;;;; package org.allbinary.gui.dialog

(defclass ExitCloseListener (JObject)
  ())

(JR.registerInterfaces (quote ExitCloseListener) (quote (CloseJDialogListenerInterface )))

    
(defun ExitCloseListener.jnew_0 ()
  (let ((this (make-instance 'ExitCloseListener)))
    (ExitCloseListener.jinit_0 this)
    this))

(defun ExitCloseListener.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_onClose_0) (cl-defgeneric jm_onClose_0 (this)))
(cl-defmethod jm_onClose_0 ((this ExitCloseListener))
  (let ()
    (cl-block jreturn
        (System.jm_exit_1 (JR.i32 (- 1))))))
(JR.inheritStatics "ExitCloseListener" "CloseJDialogListenerInterface")


(JR.classPackage "ExitCloseListener" "org.allbinary.gui.dialog")

