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

(defclass ExitRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_midlet :initform nil)
   (f_processor :initform nil)
   (f_isProgress :initform nil)))

(JR.registerInterfaces (quote ExitRunnable) (quote (Runnable )))

    
(defun ExitRunnable.jnew_3 (l_midlet l_processor l_isProgress)
  (let ((this (make-instance 'ExitRunnable)))
    (ExitRunnable.jinit_3 this l_midlet l_processor l_isProgress)
    this))

(defun ExitRunnable.jinit_3 (this l_midlet l_processor l_isProgress)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_midlet) l_midlet)
        (setf (JR.lexicalField this 'f_isProgress) l_isProgress)
        (setf (JR.lexicalField this 'f_processor) l_processor)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ExitRunnable))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_destroyAppInRunnable_2 (JR.lexicalField this 'f_midlet) nil (JR.lexicalField this 'f_isProgress))
            (jm_setDisplay_1 (JR.lexicalField this 'f_midlet) (NullCanvas.jstatic_NULL_CANVAS))
            (jm_notifyDestroyed_0 (JR.lexicalField this 'f_midlet))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_process_0 (JR.lexicalField this 'f_processor))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e)
            (condition-case jcaught (progn
                (jm_process_0 (JR.lexicalField this 'f_processor))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ExitRunnable" "Runnable")


(JR.classPackage "ExitRunnable" "org.allbinary.midlet")

