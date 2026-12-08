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

(defclass TitleProgressBarPortionSetProgressRunnable (ProgressRunnable)
  ((f_logUtil :initform nil)))

    
(defun TitleProgressBarPortionSetProgressRunnable.jnew_2 (l_midletActivity l_progressCanvas)
  (let ((this (make-instance 'TitleProgressBarPortionSetProgressRunnable)))
    (TitleProgressBarPortionSetProgressRunnable.jinit_2 this l_midletActivity l_progressCanvas)
    this))

(defun TitleProgressBarPortionSetProgressRunnable.jinit_2 (this l_midletActivity l_progressCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProgressRunnable" 2 this l_midletActivity l_progressCanvas)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this TitleProgressBarPortionSetProgressRunnable))
  (let (l_progressCanvas l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_progressCanvas (JR.lexicalField this 'f_progressCanvas))
            (jm_onSetProgress_2 (JR.lexicalField this 'f_midletActivity) (JR.i32 (+ (jm_getValue_0 (JR.lexicalField this 'f_progressCanvas)) (/ (jm_getMaxValue_0 (JR.lexicalField this 'f_progressCanvas)) (float (jm_getPortion_0 l_progressCanvas))))) (jm_getText_0 (JR.lexicalField this 'f_progressCanvas)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TitleProgressBarPortionSetProgressRunnable" "ProgressRunnable")


(JR.classPackage "TitleProgressBarPortionSetProgressRunnable" "org.allbinary.graphics.canvas.transition.progress")

