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

(defclass GameCanvasRunnable (GameRunnable)
  ((f_logUtil :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_allBinaryGameCanvas :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)))

    
(defun GameCanvasRunnable.jnew_1 (l_allBinaryGameCanvas)
  (let ((this (make-instance 'GameCanvasRunnable)))
    (GameCanvasRunnable.jinit_1 this l_allBinaryGameCanvas)
    this))

(defun GameCanvasRunnable.jinit_1 (this l_allBinaryGameCanvas)
  (JR.superInit "GameRunnable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameCanvas) l_allBinaryGameCanvas)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this GameCanvasRunnable))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setStartTime_1 (jm_getLoopTimeHelperP_0 (JR.lexicalField this 'f_allBinaryGameCanvas)) (jm_setStartTime_0 (JR.lexicalField this 'f_gameTickTimeDelayHelper)))
            (jm_update_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton))
            (jm_processGame_0 (JR.lexicalField this 'f_allBinaryGameCanvas))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processLoopSleep_0) (cl-defgeneric jm_processLoopSleep_0 (this)))
(cl-defmethod jm_processLoopSleep_0 ((this GameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (jm_processLoopSleep_0 (JR.lexicalField this 'f_allBinaryGameCanvas)))))
(JR.inheritStatics "GameCanvasRunnable" "GameRunnable")


(JR.classPackage "GameCanvasRunnable" "org.allbinary.game.displayable.canvas")

