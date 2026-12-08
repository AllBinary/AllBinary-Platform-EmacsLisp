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
;;;; package org.allbinary.game.displayable.canvas

(defclass DemoGameStartupRunnable (ABRunnable)
  ((f_logUtil :initform nil)
   (f_demoCanvas :initform nil)))

(defvar DemoGameStartupRunnable.jcell_TYPE :jnone)
(defun DemoGameStartupRunnable.jstatic_TYPE ()
  (when (eq DemoGameStartupRunnable.jcell_TYPE :jnone) (setq DemoGameStartupRunnable.jcell_TYPE 0) (setq DemoGameStartupRunnable.jcell_TYPE 4))
  DemoGameStartupRunnable.jcell_TYPE)
(defun DemoGameStartupRunnable.jset_TYPE (value) (setq DemoGameStartupRunnable.jcell_TYPE value))
(gv-define-simple-setter DemoGameStartupRunnable.jstatic_TYPE DemoGameStartupRunnable.jset_TYPE)

    
(defun DemoGameStartupRunnable.jnew_1 (l_demoCanvas)
  (let ((this (make-instance 'DemoGameStartupRunnable)))
    (DemoGameStartupRunnable.jinit_1 this l_demoCanvas)
    this))

(defun DemoGameStartupRunnable.jinit_1 (this l_demoCanvas)
  (JR.superInit "ABRunnable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_demoCanvas) l_demoCanvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this DemoGameStartupRunnable))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setRunning_1 this t)
            (jm_stopGameDemo_0 (JR.lexicalField this 'f_demoCanvas))
            (jm_create_0 (JR.lexicalField this 'f_demoCanvas))
            (jm_start_0 (JR.lexicalField this 'f_demoCanvas))
            (jm_setRunning_1 this nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_setRunning_1 this nil)
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this DemoGameStartupRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DemoGameStartupRunnable.jstatic_TYPE)))))
(JR.inheritStatics "DemoGameStartupRunnable" "ABRunnable")


(JR.classPackage "DemoGameStartupRunnable" "org.allbinary.game.displayable.canvas")

