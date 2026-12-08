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

(defclass DemoGameRunnable (GameRunnable)
  ((f_logUtil :initform nil)
   (f_demoCanvas :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)))

    
(defun DemoGameRunnable.jnew_1 (l_demoCanvas)
  (let ((this (make-instance 'DemoGameRunnable)))
    (DemoGameRunnable.jinit_1 this l_demoCanvas)
    this))

(defun DemoGameRunnable.jinit_1 (this l_demoCanvas)
  (JR.superInit "GameRunnable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_demoCanvas) l_demoCanvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this DemoGameRunnable))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setStartTime_1 (jm_getLoopTimeHelperP_0 (JR.lexicalField this 'f_demoCanvas)) (jm_setStartTime_0 (JR.lexicalField this 'f_gameTickTimeDelayHelper)))
            (jm_processGame_0 (JR.lexicalField this 'f_demoCanvas))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processLoopSleep_0) (cl-defgeneric jm_processLoopSleep_0 (this)))
(cl-defmethod jm_processLoopSleep_0 ((this DemoGameRunnable))
  (let ()
    (cl-block jreturn
        (jm_processLoopSleep_0 (JR.lexicalField this 'f_demoCanvas)))))
(JR.inheritStatics "DemoGameRunnable" "GameRunnable")


(JR.classPackage "DemoGameRunnable" "org.allbinary.game.displayable.canvas")

