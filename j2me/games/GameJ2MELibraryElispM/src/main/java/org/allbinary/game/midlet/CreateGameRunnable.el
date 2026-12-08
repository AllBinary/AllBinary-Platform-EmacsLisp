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

(defclass CreateGameRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_demoGameMidlet :initform nil)
   (f_hashtable :initform nil)
   (f_startGameMidletEvent :initform nil)))

(JR.registerInterfaces (quote CreateGameRunnable) (quote (Runnable )))

    
(defun CreateGameRunnable.jnew_2 (l_demoGameMidlet l_hashtable)
  (let ((this (make-instance 'CreateGameRunnable)))
    (CreateGameRunnable.jinit_2 this l_demoGameMidlet l_hashtable)
    this))

(defun CreateGameRunnable.jinit_2 (this l_demoGameMidlet l_hashtable)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_demoGameMidlet) l_demoGameMidlet)
        (setf (JR.lexicalField this 'f_hashtable) l_hashtable)
        (setf (JR.lexicalField this 'f_startGameMidletEvent) (DemoGameMidletEvent.jnew_2 this (slot-value (DemoGameMidletStateFactory.jm_getInstance_0) 'f_START_GAME)))))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this CreateGameRunnable))
  (let (l_progressCanvas)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_commandAction_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) l_progressCanvas)
            (jm_stopGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_setGameCanvasRunnableInterface_1 (JR.lexicalField this 'f_demoGameMidlet) (jm_createGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)))
            (jm_setLoadStateHashtable_1 (jm_getGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)) (JR.lexicalField this 'f_hashtable))
            (jm_startGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_fireEvent_1 (DemoGameMidletEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_startGameMidletEvent))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CreateGameRunnable" "Runnable")


(JR.classPackage "CreateGameRunnable" "org.allbinary.game.midlet")

