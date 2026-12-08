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
;;;; package org.allbinary.canvas

(defclass RunnableCanvas (MyCanvas)
  ((f_nullUtil :initform nil)
   (f_stdUtil :initform nil)
   (f_systemWrapper :initform nil)
   (f_tsUtil :initform nil)
   (f_thread :initform nil)
   (f_currentThread :initform nil)
   (f_running :initform nil)
   (f_loopTimeHelper :initform nil)
   (f_runnableCanvasRefreshHelper :initform nil)
   (f_commonLabels :initform nil)
   (f_threadObjectUtil :initform nil)
   (f_SET_RUNNING :initform nil)
   (f_IS_RUNNING :initform nil)
   (f_THREAD :initform nil)
   (f_NOT_EQUAL :initform nil)
   (f_PAUSE_SLEEP :initform nil)
   (f_START_PAUSE :initform nil)
   (f_END_PAUSE :initform nil)
   (f_PROCESS_LOOP_SLEEP :initform nil)
   (f_pauseWait :initform 0)
   (f_notified :initform nil)))

(JR.registerInterfaces (quote RunnableCanvas) (quote (RunnableInterface )))

    
(defun RunnableCanvas.jnew_3 (l_commandListener l_childNameList l_hasParam)
  (let ((this (make-instance 'RunnableCanvas)))
    (RunnableCanvas.jinit_3 this l_commandListener l_childNameList l_hasParam)
    this))

(defun RunnableCanvas.jinit_3 (this l_commandListener l_childNameList l_hasParam)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MyCanvas" 2 this (slot-value (CommonStrings.jm_getInstance_0) 'f_UNKNOWN) l_childNameList)
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stdUtil) (StdUtil.jm_getInstance_0))
    (setf (slot-value this 'f_systemWrapper) (ABSystemWrapper.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_thread) (NullThread.jstatic_NULL_THREAD))
    (setf (slot-value this 'f_currentThread) (NullThread.jstatic_NULL_THREAD))
    
    (setf (slot-value this 'f_loopTimeHelper) (TimeDelayHelper.jnew_1 (slot-value (NullWaitGameRunnable.jm_getInstance_0) 'f_WAIT)))
    (setf (slot-value this 'f_runnableCanvasRefreshHelper) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_commonLabels) (CommonLabels.jm_getInstance_0))
    (setf (slot-value this 'f_threadObjectUtil) (ThreadObjectUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SET_RUNNING) "setRunning")
    (setf (slot-value this 'f_IS_RUNNING) "isRunning")
    (setf (slot-value this 'f_THREAD) "Thread: ")
    (setf (slot-value this 'f_NOT_EQUAL) " != ")
    (setf (slot-value this 'f_PAUSE_SLEEP) "pause sleep")
    (setf (slot-value this 'f_START_PAUSE) "start pause - game thread sleep at: ")
    (setf (slot-value this 'f_END_PAUSE) "end pause - game thread sleep at: ")
    (setf (slot-value this 'f_PROCESS_LOOP_SLEEP) "processLoopSleep")
    (setf (slot-value this 'f_pauseWait) 0)
    (setf (slot-value this 'f_notified) nil) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "RunnableCanvas delay: ") (slot-value (JR.lexicalField this 'f_loopTimeHelper) 'f_delay))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_runnableCanvasRefreshHelper) (RunnableCanvasRefreshHelper.jnew_1 this))
        (if (not (null l_commandListener))
            (progn
            (jm_initCommands_1 this l_commandListener))
            (if l_hasParam
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "commandListener was null" this "initCommands"))))))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this RunnableCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this "initCommands"))))

    
(unless (fboundp 'jm_isMainCanvas_0) (cl-defgeneric jm_isMainCanvas_0 (this)))
(cl-defmethod jm_isMainCanvas_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (if (not (null (jm_getCustomCommandListener_0 this)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this RunnableCanvas) l_thread)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_thread) l_thread))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this RunnableCanvas) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running)
        (if (not (JR.lexicalField this 'f_running))
            (progn
            (setf (JR.lexicalField this 'f_thread) (NullThread.jstatic_NULL_THREAD))
            (JR.withMonitor (this)
                (jm_notifyObject_1 (JR.lexicalField this 'f_threadObjectUtil) this))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_IS_RUNNING)) (JR.lexicalField this 'f_running))) this (JR.lexicalField this 'f_SET_RUNNING)))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this RunnableCanvas))
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_thread) (JR.lexicalField this 'f_currentThread))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_running)))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_THREAD))
            (if (not (null (JR.lexicalField this 'f_thread)))
                (progn
                (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_thread)))))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NOT_EQUAL))
            (if (not (null (JR.lexicalField this 'f_currentThread)))
                (progn
                (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_currentThread)))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_IS_RUNNING))
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getLoopTimeHelperP_0) (cl-defgeneric jm_getLoopTimeHelperP_0 (this)))
(cl-defmethod jm_getLoopTimeHelperP_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_loopTimeHelper)))))

    
(unless (fboundp 'jm_setWait_1) (cl-defgeneric jm_setWait_1 (this p1)))
(cl-defmethod jm_setWait_1 ((this RunnableCanvas) l_wait)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_loopTimeHelper) 'f_delay) l_wait)
        (setf (JR.lexicalField this 'f_pauseWait) (JR.i64 (* (JR.i64 l_wait) 3)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "setWait - delay: ") (slot-value (JR.lexicalField this 'f_loopTimeHelper) 'f_delay))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR)))))

    
(unless (fboundp 'jm_getWait_0) (cl-defgeneric jm_getWait_0 (this)))
(cl-defmethod jm_getWait_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_loopTimeHelper) 'f_delay)))))

    
(unless (fboundp 'jm_setCurrentThread_0) (cl-defgeneric jm_setCurrentThread_0 (this)))
(cl-defmethod jm_setCurrentThread_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentThread) (Thread.jm_currentThread_0)))))

    
(unless (fboundp 'jm_setCurrentThreadFake_0) (cl-defgeneric jm_setCurrentThreadFake_0 (this)))
(cl-defmethod jm_setCurrentThreadFake_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentThread) (JR.lexicalField this 'f_thread)))))

    
(unless (fboundp 'jm_showNotify_0) (cl-defgeneric jm_showNotify_0 (this)))
(cl-defmethod jm_showNotify_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_stopWaiting_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "showNotify" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_stopWaiting_0) (cl-defgeneric jm_stopWaiting_0 (this)))
(cl-defmethod jm_stopWaiting_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_notified) t)
        (JR.withMonitor (this)
            (jm_notifyObject_1 (JR.lexicalField this 'f_threadObjectUtil) this))
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_waitOnNotify_1) (cl-defgeneric jm_waitOnNotify_1 (this p1)))
(cl-defmethod jm_waitOnNotify_1 ((this RunnableCanvas) l_wait)
  (let ()
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_notified))
            (progn
            (if (> l_wait 0)
                (progn
                (jm_waitObjectFor_2 (JR.lexicalField this 'f_threadObjectUtil) this l_wait))
                (progn
                (jm_waitObject_1 (JR.lexicalField this 'f_threadObjectUtil) this))))))))

    
(unless (fboundp 'jm_processSleep_0) (cl-defgeneric jm_processSleep_0 (this)))
(cl-defmethod jm_processSleep_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (Thread.jm_sleep_1 (JR.lexicalField this 'f_pauseWait)))))

    
(unless (fboundp 'jm_isPausable_0) (cl-defgeneric jm_isPausable_0 (this)))
(cl-defmethod jm_isPausable_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_processGameSleep_1) (cl-defgeneric jm_processGameSleep_1 (this p1)))
(cl-defmethod jm_processGameSleep_1 ((this RunnableCanvas) l_sleep)
  (let ()
    (cl-block jreturn
        (Thread.jm_sleep_1 l_sleep))))

    
(unless (fboundp 'jm_processLoopSleep_0) (cl-defgeneric jm_processLoopSleep_0 (this)))
(cl-defmethod jm_processLoopSleep_0 ((this RunnableCanvas))
  (let (l_stringMaker l_currentTimeMillis l_elapsedTime l_wait)
    (cl-block jreturn
        (jm_process_0 (JR.lexicalField this 'f_runnableCanvasRefreshHelper))
        (if (jm_isPaused_0 this)
            (progn
            (setf l_stringMaker (StringMaker.jnew_0))
            (if (and (jm_isRunning_0 this) (not (jm_isSingleThread_0 this)))
                (progn
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (setf l_currentTimeMillis (jm_currentTimeMillis_0 (JR.lexicalField this 'f_systemWrapper)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_appendlong_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_START_PAUSE)) l_currentTimeMillis) (JR.lexicalField this 'f_PAUSE_SLEEP)) (JR.lexicalField this 'f_pauseWait))) this (JR.lexicalField this 'f_PROCESS_LOOP_SLEEP))
                (cl-block jbreak (while (and (and (jm_isPaused_0 this) (jm_isRunning_0 this)) (not (jm_isSingleThread_0 this)))
                        (cl-block jcontinue
                    (jm_processSleep_0 this)
                    (if (not (jm_isPausable_0 this))
                        (progn
                        (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_END_PAUSE)) l_currentTimeMillis)) this (JR.lexicalField this 'f_PROCESS_LOOP_SLEEP))
                        (cl-return-from jreturn))))))))))
        (setf l_elapsedTime (jm_getElapsedTNT_0 (JR.lexicalField this 'f_loopTimeHelper)))
        (setf l_wait (JR.i64 (slot-value (JR.lexicalField this 'f_loopTimeHelper) 'f_delay)))
        (if (> l_elapsedTime l_wait)
            (progn
            (setf l_elapsedTime l_wait))
            (progn
            (jm_processGameSleep_1 this (JR.i64 (- l_wait l_elapsedTime))))))))

    
(unless (fboundp 'jm_isSingleThread_0) (cl-defgeneric jm_isSingleThread_0 (this)))
(cl-defmethod jm_isSingleThread_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (jm_setCurrentThread_0 this))))

    
(unless (fboundp 'jm_end2_0) (cl-defgeneric jm_end2_0 (this)))
(cl-defmethod jm_end2_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this RunnableCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))
(JR.inheritStatics "RunnableCanvas" "MyCanvas")
(JR.inheritStatics "RunnableCanvas" "RunnableInterface")


(JR.classPackage "RunnableCanvas" "org.allbinary.canvas")

