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
;;;; package org.allbinary.game.midlet

(defclass DemoRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_demoGameMidlet :initform nil)
   (f_startDemoGameMidletEvent :initform nil)))

(JR.registerInterfaces (quote DemoRunnable) (quote (Runnable )))

    
(defun DemoRunnable.jnew_1 (l_demoGameMidlet)
  (let ((this (make-instance 'DemoRunnable)))
    (DemoRunnable.jinit_1 this l_demoGameMidlet)
    this))

(defun DemoRunnable.jinit_1 (this l_demoGameMidlet)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_demoGameMidlet) l_demoGameMidlet)
        (setf (JR.lexicalField this 'f_startDemoGameMidletEvent) (DemoGameMidletEvent.jnew_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (DemoGameMidletStateFactory.jm_getInstance_0) 'f_START_DEMO)))))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this DemoRunnable))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) "GameCanvasRunnableInterface")) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_commandAction_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) (ProgressCanvasFactory.jm_getInstance_0))
            (jm_setGameCanvasRunnableInterface_1 (JR.lexicalField this 'f_demoGameMidlet) (jm_createDemoGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)))
            (jm_demoSetup_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_fireEvent_1 (DemoGameMidletEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_startDemoGameMidletEvent))
            (jm_startGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_postDemoSetup_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "DemoRunnable" "Runnable")


(JR.classPackage "DemoRunnable" "org.allbinary.game.midlet")

