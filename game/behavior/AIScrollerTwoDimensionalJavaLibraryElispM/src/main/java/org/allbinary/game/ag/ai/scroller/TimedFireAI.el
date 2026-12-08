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
;;;; package org.allbinary.game.ag.ai.scroller

(defclass TimedFireAI (BasicAI)
  ((f_maxFireDelayTimeHelper :initform nil)
   (f_delay :initform 0)))

(defvar TimedFireAI.jcell_TIME :jnone)
(defun TimedFireAI.jstatic_TIME ()
  (when (eq TimedFireAI.jcell_TIME :jnone) (setq TimedFireAI.jcell_TIME nil) (setq TimedFireAI.jcell_TIME (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 1)))
  TimedFireAI.jcell_TIME)
(defun TimedFireAI.jset_TIME (value) (setq TimedFireAI.jcell_TIME value))
(gv-define-simple-setter TimedFireAI.jstatic_TIME TimedFireAI.jset_TIME)

    
(defun TimedFireAI.jnew_3 (l_delay l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'TimedFireAI)))
    (TimedFireAI.jinit_3 this l_delay l_ownerLayerInterface l_gameInput)
    this))

(defun TimedFireAI.jinit_3 (this l_delay l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_maxFireDelayTimeHelper) (TimeDelayHelper.jnew_1 0))
     nil)
        (setf (JR.lexicalField this 'f_delay) l_delay)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this TimedFireAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_timeFiredInterface)
    (cl-block jreturn
        (setf l_timeFiredInterface (jm_getOwnerLayerInterface_0 this))
        (if (and (jm_isTime_1 (JR.lexicalField this 'f_maxFireDelayTimeHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime)) (< (JR.i64 (+ (jm_getLastFireTime_0 l_timeFiredInterface) (slot-value (JR.lexicalField this 'f_maxFireDelayTimeHelper) 'f_delay))) (jm_getStartTime_0 (JR.lexicalField this 'f_maxFireDelayTimeHelper))))
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1))
            (setf (slot-value (JR.lexicalField this 'f_maxFireDelayTimeHelper) 'f_delay) (JR.lexicalField this 'f_delay))))))))
(JR.inheritStatics "TimedFireAI" "BasicAI")


(JR.classPackage "TimedFireAI" "org.allbinary.game.ag.ai.scroller")

