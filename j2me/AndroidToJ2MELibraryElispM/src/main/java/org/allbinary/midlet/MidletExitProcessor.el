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
;;;; package org.allbinary.midlet

(defclass MidletExitProcessor (Processor)
  ((f_midlet :initform nil)))

    
(defun MidletExitProcessor.jnew_1 (l_midlet)
  (let ((this (make-instance 'MidletExitProcessor)))
    (MidletExitProcessor.jinit_1 this l_midlet)
    this))

(defun MidletExitProcessor.jinit_1 (this l_midlet)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_midlet) l_midlet)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this MidletExitProcessor))
  (let ()
    (cl-block jreturn
        (jm_exit_0 (JR.lexicalField this 'f_midlet)))))
(JR.inheritStatics "MidletExitProcessor" "Processor")


(JR.classPackage "MidletExitProcessor" "org.allbinary.midlet")

