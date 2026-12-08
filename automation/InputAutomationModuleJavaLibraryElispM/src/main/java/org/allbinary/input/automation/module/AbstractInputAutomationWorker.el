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
;;;; package org.allbinary.input.automation.module

(defclass AbstractInputAutomationWorker (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_index :initform 0)
   (f_running :initform nil)
   (f_inputAutomationActionInterface :initform nil)
   (f_captureWorkerInterface :initform nil)
   (f_imageComparisonWorker :initform nil)
   (f_motionRectanglesWorker :initform nil)
   (f_captureThread :initform nil)))

(JR.registerInterfaces (quote AbstractInputAutomationWorker) (quote (RunnableInterface )))

    
(defun AbstractInputAutomationWorker.jnew_1 (l_inputAutomationActionInterface)
  (let ((this (make-instance 'AbstractInputAutomationWorker)))
    (AbstractInputAutomationWorker.jinit_1 this l_inputAutomationActionInterface)
    this))

(defun AbstractInputAutomationWorker.jinit_1 (this l_inputAutomationActionInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this AbstractInputAutomationWorker) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this AbstractInputAutomationWorker) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_isAnyDataWorkerRunning_0) (cl-defgeneric jm_isAnyDataWorkerRunning_0 (this)))
(cl-defmethod jm_isAnyDataWorkerRunning_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (if (and (not (null (JR.lexicalField this 'f_captureThread))) (or (or (or (jm_isAlive_0 (JR.lexicalField this 'f_captureThread)) (jm_isRunning_0 (jm_getCaptureWorker_0 this))) (jm_isRunning_0 (jm_getMotionRectanglesWorker_0 this))) (jm_isRunning_0 (jm_getImageComparisonWorker_0 this))))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_startDataWorkers_0) (cl-defgeneric jm_startDataWorkers_0 (this)))
(cl-defmethod jm_startDataWorkers_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (if (not (jm_isAnyDataWorkerRunning_0 this))
            (progn
            (setf (JR.lexicalField this 'f_captureThread) (Thread.jnew_1 (jm_getCaptureWorker_0 this)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Starting CaptureWorkers - Need more images - Thread State: " (JR.toString (jm_getState_0 (JR.lexicalField this 'f_captureThread)))) this "startCaptureWorkers")
            (jm_start_0 (JR.lexicalField this 'f_captureThread)))))))

    
(unless (fboundp 'jm_waitForDataWorkers_0) (cl-defgeneric jm_waitForDataWorkers_0 (this)))
(cl-defmethod jm_waitForDataWorkers_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-block jbreak (while (jm_isAnyDataWorkerRunning_0 this)
                (cl-block jcontinue
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Waiting" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (Thread.jm_sleep_1 250)))))))

    
(unless (fboundp 'jm_stopDataWorkers_0) (cl-defgeneric jm_stopDataWorkers_0 (this)))
(cl-defmethod jm_stopDataWorkers_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (jm_setRunning_1 (jm_getCaptureWorker_0 this) nil))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this AbstractInputAutomationWorker))
  (let (l_timeHelper)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (cl-block jbreak (while (jm_isRunning_0 this)
                    (cl-block jcontinue
                (jm_setStartTimeTNT_0 l_timeHelper)
                (jm_process_0 this)
                (setf (JR.lexicalField this 'f_index) (JR.i64 (+ (JR.lexicalField this 'f_index) 1)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) " Index: ") (JR.str (JR.lexicalField this 'f_index))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))
            (jm_stopDataWorkers_0 this)
            (jm_waitForDataWorkers_0 this)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getInputAutomationActionInterface_0) (cl-defgeneric jm_getInputAutomationActionInterface_0 (this)))
(cl-defmethod jm_getInputAutomationActionInterface_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationActionInterface)))))

    
(unless (fboundp 'jm_setInputAutomationActionInterface_1) (cl-defgeneric jm_setInputAutomationActionInterface_1 (this p1)))
(cl-defmethod jm_setInputAutomationActionInterface_1 ((this AbstractInputAutomationWorker) l_inputAutomationActionInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationActionInterface) l_inputAutomationActionInterface))))

    
(unless (fboundp 'jm_getCaptureWorker_0) (cl-defgeneric jm_getCaptureWorker_0 (this)))
(cl-defmethod jm_getCaptureWorker_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_captureWorkerInterface)))))

    
(unless (fboundp 'jm_setCaptureWorker_1) (cl-defgeneric jm_setCaptureWorker_1 (this p1)))
(cl-defmethod jm_setCaptureWorker_1 ((this AbstractInputAutomationWorker) l_captureWorkerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_captureWorkerInterface) l_captureWorkerInterface))))

    
(unless (fboundp 'jm_getImageComparisonWorker_0) (cl-defgeneric jm_getImageComparisonWorker_0 (this)))
(cl-defmethod jm_getImageComparisonWorker_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageComparisonWorker)))))

    
(unless (fboundp 'jm_setImageComparisonWorker_1) (cl-defgeneric jm_setImageComparisonWorker_1 (this p1)))
(cl-defmethod jm_setImageComparisonWorker_1 ((this AbstractInputAutomationWorker) l_imageComparisonWorker)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparisonWorker) l_imageComparisonWorker))))

    
(unless (fboundp 'jm_getMotionRectanglesWorker_0) (cl-defgeneric jm_getMotionRectanglesWorker_0 (this)))
(cl-defmethod jm_getMotionRectanglesWorker_0 ((this AbstractInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionRectanglesWorker)))))

    
(unless (fboundp 'jm_setMotionRectanglesWorker_1) (cl-defgeneric jm_setMotionRectanglesWorker_1 (this p1)))
(cl-defmethod jm_setMotionRectanglesWorker_1 ((this AbstractInputAutomationWorker) l_motionRectanglesWorker)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionRectanglesWorker) l_motionRectanglesWorker))))
(JR.inheritStatics "AbstractInputAutomationWorker" "RunnableInterface")


(JR.classPackage "AbstractInputAutomationWorker" "org.allbinary.input.automation.module")

