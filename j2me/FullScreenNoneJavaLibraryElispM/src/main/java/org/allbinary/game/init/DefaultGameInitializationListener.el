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
;;;; package org.allbinary.game.init

(defclass DefaultGameInitializationListener (JObject)
  ((f_logUtil :initform nil)
   (f_swtJOGLProcessor :initform nil)
   (f_firstTime :initform nil)))

(JR.registerInterfaces (quote DefaultGameInitializationListener) (quote (GameInitializedListenerInterface )))

    
(defun DefaultGameInitializationListener.jnew_0 ()
  (let ((this (make-instance 'DefaultGameInitializationListener)))
    (DefaultGameInitializationListener.jinit_0 this)
    this))

(defun DefaultGameInitializationListener.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_swtJOGLProcessor) (SWTJOGLProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_firstTime) t)
  (let (l_gameInitializedEventHandler)
    (cl-block jreturn
        (setf l_gameInitializedEventHandler (GameInitializedEventHandler.jm_getInstance_0))
        (jm_removeAllListeners_0 l_gameInitializedEventHandler)
        (jm_addListenerInterface_1 l_gameInitializedEventHandler this)))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this DefaultGameInitializationListener) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onGameInitialized_1) (cl-defgeneric jm_onGameInitialized_1 (this p1)))
(cl-defmethod jm_onGameInitialized_1 ((this DefaultGameInitializationListener) l_gameInitializedEvent)
  (let (l_ON_GAME_INITIALIZED l_commonStrings)
    (cl-block jreturn
        (setf l_ON_GAME_INITIALIZED "onGameInitialized")
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this l_ON_GAME_INITIALIZED)
            (cl-block jbreak (while (not (jm_isHolderCreated_0 (JR.lexicalField this 'f_swtJOGLProcessor)))
                    (cl-block jcontinue
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_UPDATE) this l_ON_GAME_INITIALIZED)
                (Thread.jm_sleep_1 20))))
            (jm_init_1 (FeatureResourceInitializationUtil.jm_getInstance_0) (jm_getLevel_0 l_gameInitializedEvent))
            (if (JR.lexicalField this 'f_firstTime)
                (progn
                (setf (JR.lexicalField this 'f_firstTime) nil))
                (progn
                (jm_onSurfaceChanged_0 (JR.lexicalField this 'f_swtJOGLProcessor))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this l_ON_GAME_INITIALIZED l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "DefaultGameInitializationListener" "GameInitializedListenerInterface")


(JR.classPackage "DefaultGameInitializationListener" "org.allbinary.game.init")

