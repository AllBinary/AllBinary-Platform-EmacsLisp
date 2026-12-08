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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass ProgressRunnable (ARunnable)
  ((f_midletActivity :initform nil)
   (f_progressCanvas :initform nil)))

    
(defun ProgressRunnable.jnew_2 (l_midletActivity l_progressCanvas)
  (let ((this (make-instance 'ProgressRunnable)))
    (ProgressRunnable.jinit_2 this l_midletActivity l_progressCanvas)
    this))

(defun ProgressRunnable.jinit_2 (this l_midletActivity l_progressCanvas)
  (JR.superInit "ARunnable" 0 this)
    
    
  (let (l_midletActivity2)
    (cl-block jreturn
        (setf l_midletActivity2 l_midletActivity)
        (setf (JR.lexicalField this 'f_midletActivity) l_midletActivity2)
        (setf (JR.lexicalField this 'f_progressCanvas) l_progressCanvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ProgressRunnable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ProgressRunnable" "ARunnable")


(JR.classPackage "ProgressRunnable" "org.allbinary.graphics.canvas.transition.progress")

