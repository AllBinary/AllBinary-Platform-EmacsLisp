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

(defclass ShowTitleProgressBarRunnable (ProgressRunnable)
  ((f_logUtil :initform nil)
   (f_FADE_IN_HALF :initform nil)))

    
(defun ShowTitleProgressBarRunnable.jnew_2 (l_midletActivity l_progressCanvas)
  (let ((this (make-instance 'ShowTitleProgressBarRunnable)))
    (ShowTitleProgressBarRunnable.jinit_2 this l_midletActivity l_progressCanvas)
    this))

(defun ShowTitleProgressBarRunnable.jinit_2 (this l_midletActivity l_progressCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProgressRunnable" 2 this l_midletActivity l_progressCanvas)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_FADE_IN_HALF) (vector (slot-value (TransistionTypes.jm_getInstance_0) 'f_FADE_IN_TO_HALF_ALPHA) (slot-value (TransistionTypes.jm_getInstance_0) 'f_FADE_IN_FROM_HALF_ALPHA))) nil)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ShowTitleProgressBarRunnable))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_onShowProgress_2 (JR.lexicalField this 'f_midletActivity) nil (JR.lexicalField this 'f_FADE_IN_HALF))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ShowTitleProgressBarRunnable" "ProgressRunnable")


(JR.classPackage "ShowTitleProgressBarRunnable" "org.allbinary.graphics.canvas.transition.progress")

